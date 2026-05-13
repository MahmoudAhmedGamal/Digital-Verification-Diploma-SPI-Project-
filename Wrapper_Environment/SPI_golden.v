module SPI_golden(
    input clk,rst_n,SS_n,
    input      MOSI,
    input [7:0]tx_data,
    input      tx_valid,

    output reg      MISO,
    output reg [9:0]rx_data,
    output reg      rx_valid
);
    parameter IDLE     = 3'b000;
    parameter WRITE    = 3'b001;
    parameter CHK_CMD  = 3'b010;
    parameter READ_ADD = 3'b011;
    parameter READ_DATA= 3'b100;
    reg [2:0] state , next_state;
    reg read_signal;
    reg [3:0] bit_index;

    always @(posedge clk) begin
        if(!rst_n)begin
            state       <= IDLE;
        end
        else begin
            state       <= next_state; 
        end
    end

    always @(*) begin
        case(state)
            IDLE:begin
                if(!SS_n)
                    next_state = CHK_CMD;
                else 
                    next_state = IDLE;
            end
            CHK_CMD:begin
                if (!SS_n && MOSI && read_signal)
                    next_state = READ_DATA;
                else if(!SS_n && MOSI && !read_signal)
                    next_state = READ_ADD;
                else if(!SS_n && !MOSI)
                    next_state = WRITE;
                else if(SS_n)
                    next_state = IDLE;
            end
            WRITE:begin
                if(!SS_n)
                    next_state = WRITE;
                else 
                    next_state = IDLE;
            end
            READ_ADD:begin
                if(!SS_n)
                    next_state = READ_ADD;
                else 
                    next_state = IDLE;
            end
            READ_DATA:begin
                if(!SS_n)
                    next_state = READ_DATA;
                else 
                    next_state = IDLE;
            end
        endcase
    end
    always @(posedge clk)begin
        if(!rst_n)begin
            MISO         <= 0;
            bit_index      <= 0;
            read_signal  <= 0;
            rx_data      <= 0;
            rx_valid     <= 0;
        end
        else begin
            next_state = state;
        if(state == IDLE) begin
            rx_valid <= 0; 
        end
        else if(state == CHK_CMD) begin
            bit_index <= 10;
        end
        else if(state == WRITE) begin
            if (bit_index > 0) begin
            rx_data[bit_index-1] <= MOSI;
            bit_index <= bit_index - 1;
            end
            else begin
            rx_valid <= 1;
            end
        end
        else if(state == READ_ADD) begin
            if (bit_index > 0) begin
            rx_data[bit_index-1] <= MOSI;
            bit_index <= bit_index - 1;
            end
            else begin
                rx_valid <= 1;
                read_signal <= 1;
            end
        end
        else if(state == READ_DATA) begin
            if (tx_valid) begin
                rx_valid <= 0;
                if (bit_index > 0) begin
                    MISO <= tx_data[bit_index-1];
                    bit_index <= bit_index - 1;
                end
                else begin
                    read_signal <= 0;
                end
            end
            else begin
                if (bit_index > 0) begin
                    rx_data[bit_index-1] <= MOSI;
                    bit_index <= bit_index - 1;
                end
                else begin
                    rx_valid <= 1;
                    bit_index <= 9;
                end
            end
        end
        end
    end

endmodule : SPI_golden