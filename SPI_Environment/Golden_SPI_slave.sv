module Golden(SPI_slave_if.Golden sif);
    import SPI_slave_shared_pkg::*;

    SPI_slave_state_e state , next_state;

    reg read_signal;
    reg [3:0] bit_index;

    always @(posedge sif.clk) begin
        if(!sif.rst_n)begin
            state       <= IDLE;
        end
        else begin
            state       <= next_state; 
        end
    end

    always @(*) begin
        case(state)
            IDLE:begin
                if(!sif.SS_n)
                    next_state = CHK_CMD;
                else 
                    next_state = IDLE;
            end
            CHK_CMD:begin
                if (!sif.SS_n && sif.MOSI && read_signal)
                    next_state = READ_DATA;
                else if(!sif.SS_n && sif.MOSI && !read_signal)
                    next_state = READ_ADD;
                else if(!sif.SS_n && !sif.MOSI)
                    next_state = WRITE;
                else if(sif.SS_n)
                    next_state = IDLE;
            end
            WRITE:begin
                if(!sif.SS_n)
                    next_state = WRITE;
                else 
                    next_state = IDLE;
            end
            READ_ADD:begin
                if(!sif.SS_n)
                    next_state = READ_ADD;
                else 
                    next_state = IDLE;
            end
            READ_DATA:begin
                if(!sif.SS_n)
                    next_state = READ_DATA;
                else 
                    next_state = IDLE;
            end
        endcase
    end
    always @(posedge sif.clk)begin
        if(!sif.rst_n)begin
            sif.MISO_ref         <= 0;
            bit_index      <= 0;
            read_signal  <= 0;
            sif.rx_data_ref      <= 0;
            sif.rx_valid_ref     <= 0;
        end
        else begin
            next_state = state;
        if(state == IDLE) begin
            sif.rx_valid_ref <= 0; 
        end
        else if(state == CHK_CMD) begin
            bit_index <= 10;
        end
        else if(state == WRITE) begin
            if (bit_index > 0) begin
            sif.rx_data_ref[bit_index-1] <= sif.MOSI;
            bit_index <= bit_index - 1;
            end
            else begin
            sif.rx_valid_ref <= 1;
            end
        end
        else if(state == READ_ADD) begin
            if (bit_index > 0) begin
            sif.rx_data_ref[bit_index-1] <= sif.MOSI;
            bit_index <= bit_index - 1;
            end
            else begin
                sif.rx_valid_ref <= 1;
                read_signal <= 1;
            end
        end
        else if(state == READ_DATA) begin
            if (sif.tx_valid) begin
                sif.rx_valid_ref <= 0;
                if (bit_index > 0) begin
                    sif.MISO_ref <= sif.tx_data[bit_index-1];
                    bit_index <= bit_index - 1;
                end
                else begin
                    read_signal <= 0;
                end
            end
            else begin
                if (bit_index > 0) begin
                    sif.rx_data_ref[bit_index-1] <= sif.MOSI;
                    bit_index <= bit_index - 1;
                end
                else begin
                    sif.rx_valid_ref <= 1;
                    bit_index <= 9;
                end
            end
        end
        end
    end

endmodule