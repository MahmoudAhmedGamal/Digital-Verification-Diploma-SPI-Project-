module SPI_wrapper_golden(
    input clk,
    input rst_n,
    input SS_n,
    input MOSI,
    output MISO
);
    wire [7:0] tx_data;
    wire tx_valid;
    wire [9:0] rx_data;
    wire rx_valid;

    SPI_golden u_SPI_Slave(
        .clk(clk),
        .rst_n(rst_n),
        .SS_n(SS_n),
        .MOSI(MOSI),
        .tx_data(tx_data),
        .tx_valid(tx_valid),
        .MISO(MISO),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );

    RAM_golden_model u_SPI_ram(
        .clk(clk),
        .rst_n(rst_n),
        .din(rx_data),
        .rx_valid(rx_valid),
        .dout(tx_data),
        .tx_valid(tx_valid)
    );
endmodule