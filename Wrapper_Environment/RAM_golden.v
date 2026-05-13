module RAM_golden_model(
    input clk,
    input rst_n,
    input [9:0] din,
    input rx_valid,
    output reg [7:0] dout,
    output reg tx_valid
);
    parameter ADDR_WIDTH = 8;
    parameter DATA_WIDTH = 256;
    reg [7:0] mem [DATA_WIDTH-1:0];
    reg [ADDR_WIDTH-1:0] Wr_Addr, Rd_Addr;
    always @(posedge clk) begin
        if(!rst_n) begin
            Rd_Addr <= 0;
            Wr_Addr <= 0;
            dout     <= 0;
            tx_valid <= 0;
        end
        else begin
            if(rx_valid) begin
                case(din[9:8])
                    2'b00: begin // write address
                        Wr_Addr <= din[ADDR_WIDTH-1:0];
                        tx_valid <= 0;
                    end
                    2'b01: begin // write data
                        mem[Wr_Addr] <= din;
                        tx_valid <= 0;
                    end
                    2'b10: begin // read address
                        Rd_Addr <= din[ADDR_WIDTH-1:0];
                        tx_valid <= 0;
                    end
                    2'b11: begin // read data
                        dout <= mem[Rd_Addr];
                        tx_valid <= 1;
                    end
                endcase
            end
        end
    end
endmodule