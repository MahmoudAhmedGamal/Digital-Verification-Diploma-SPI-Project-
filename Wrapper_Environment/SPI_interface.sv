interface SPI_interface(clk);
    input bit clk;
    logic MOSI;
    logic MISO,MISO_rf;
    logic SS_n;
    logic rst_n;
    logic [9:0] rx_data,rx_data_rf;
    logic rx_valid,rx_valid_rf;
    logic [7:0] tx_data;
    logic tx_valid;

    modport DUT (
        input MOSI,
        input SS_n,
        input clk,
        input rst_n,
        output MISO,
        output rx_data,
        output rx_valid,
        input tx_data,
        input tx_valid
    );
    modport golden_model (
        input MOSI,
        input SS_n,
        input clk,
        input rst_n,
        output MISO_rf,
        output rx_data_rf,
        output rx_valid_rf,
        input tx_data,
        input tx_valid
    );

endinterface : SPI_interface