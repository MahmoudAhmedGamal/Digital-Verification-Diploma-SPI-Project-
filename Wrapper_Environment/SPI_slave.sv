module SLAVE (MOSI,MISO,SS_n,clk,rst_n,rx_data,rx_valid,tx_data,tx_valid);

localparam IDLE      = 3'b000;
localparam CHK_CMD   = 3'b001;
localparam WRITE     = 3'b010;
localparam READ_ADD  = 3'b011;
localparam READ_DATA = 3'b100;

input            MOSI, clk, rst_n, SS_n, tx_valid;
input      [7:0] tx_data;
output reg [9:0] rx_data;
output reg       rx_valid, MISO;

reg [3:0] counter;
reg       received_address;

reg [2:0] cs, ns;

always @(posedge clk) begin
    if (~rst_n) begin
        cs <= IDLE;
    end
    else begin
        cs <= ns;
    end
end

always @(*) begin
    case (cs)
        IDLE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = CHK_CMD;
        end
        CHK_CMD : begin
            if (SS_n)
                ns = IDLE;
            else begin
                if (~MOSI)
                    ns = WRITE;
                else begin
                    if (~received_address)
                        ns = READ_ADD; 
                    else
                        ns = READ_DATA;
                end
            end
        end
        WRITE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = WRITE;
        end
        READ_ADD : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = READ_ADD;
        end
        READ_DATA : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = READ_DATA;
        end
    endcase
end

always @(posedge clk) begin
    if (~rst_n) begin 
        rx_data <= 0;
        rx_valid <= 0;
        received_address <= 0;
        counter <= 0;//////////////////////////////////////////////////
        MISO <= 0;
    end
    else begin
        case (cs)
            IDLE : begin
                rx_valid <= 0;
            end
            CHK_CMD : begin
                counter <= 10;      
            end
            WRITE : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                end
            end
            READ_ADD : begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                else begin
                    rx_valid <= 1;
                    received_address <= 1;
                end
            end
            READ_DATA : begin
                if (tx_valid) begin
                    rx_valid <= 0;
                    if (counter > 0) begin
                        MISO <= tx_data[counter-1];
                        counter <= counter - 1;
                    end
                    else begin
                        received_address <= 0;
                    end
                end
                else begin
                    if (counter > 0) begin
                        rx_data[counter-1] <= MOSI;
                        counter <= counter - 1;
                    end
                    else begin
                        rx_valid <= 1;
                        counter <= 9;//////////////////////////////////////////////////
                    end
                end
            end
        endcase
    end
end
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
`ifdef SIM
    //Property/////////////////////////////////////////////////////////////////////////////////////////////////
    //SPI_10,SPI_11,SPI_12,SPI_13,SPI_14,SPI_15,SPI_16
    property p_IDLE_to_CHK_CMD;
        @(posedge clk) disable iff (!rst_n) (cs == IDLE && !SS_n) |=> (cs == CHK_CMD);
    endproperty

    property p_CHK_CMD_to_WRITE;
        @(posedge clk) disable iff (!rst_n) (cs == CHK_CMD && !MOSI) |=> (cs == WRITE);
    endproperty

    property p_CHK_CMD_to_READ_ADD;
        @(posedge clk) disable iff (!rst_n) (cs == CHK_CMD && MOSI && !received_address) |=> (cs == READ_ADD);  
    endproperty

    property p_CHK_CMD_to_READ_DATA;
        @(posedge clk) disable iff (!rst_n) (cs == CHK_CMD && MOSI && received_address) |=> (cs == READ_DATA);
    endproperty

    property p_WRITE_to_IDLE;
        @(posedge clk) disable iff (!rst_n) (cs == WRITE && SS_n) |=> (cs == IDLE);
    endproperty

    property p_READ_ADD_to_IDLE;
        @(posedge clk) disable iff (!rst_n) (cs == READ_ADD && SS_n) |=> (cs == IDLE);
    endproperty

    property p_READ_DATA_to_IDLE;
        @(posedge clk) disable iff (!rst_n) (cs == READ_DATA && SS_n) |=> (cs == IDLE);
    endproperty


    //Assertions////////////////////////////////////////////////////////////////////////////////////////////////
    //SPI_10
    assert property (p_IDLE_to_CHK_CMD) else $error("Illegal FSM transition: IDLE must only go to CHK_CMD");
    //SPI_11
    assert property (p_CHK_CMD_to_READ_ADD) else $error("Illegal FSM transition: CHK_CMD must only go to READ_AD");
    //SPI_12
    assert property (p_CHK_CMD_to_READ_DATA) else $error("Illegal FSM transition: CHK_CMD must only go toREAD_DATA");
    //SPI_13
    assert property (p_CHK_CMD_to_WRITE) else $error("Illegal FSM transition: CHK_CMD must only go to WRITE");
    //SPI_14
    assert property (p_WRITE_to_IDLE) else $error("Illegal FSM transition: WRITE must return to IDLE");
    //SPI_15
    assert property (p_READ_ADD_to_IDLE) else $error("Illegal FSM transition: READ_ADD must return to IDLE");
    //SPI_16
    assert property (p_READ_DATA_to_IDLE) else $error("Illegal FSM transition: READ_DATA must return to IDLE");

    //Coverage////////////////////////////////////////////////////////////////////////////////////////////////
    cover property (p_IDLE_to_CHK_CMD);
    cover property (p_CHK_CMD_to_READ_ADD);
    cover property (p_CHK_CMD_to_READ_DATA);
    cover property (p_CHK_CMD_to_WRITE);
    cover property (p_WRITE_to_IDLE);
    cover property (p_READ_ADD_to_IDLE);
    cover property (p_READ_DATA_to_IDLE);
    
`endif

endmodule