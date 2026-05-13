interface SPI_wrapper_interface(clk);
    input bit clk;
    logic MOSI, SS_n, rst_n;
    logic MISO, MISO_rf;
    logic [9:0] rx_data_din;
    logic       rx_valid;
    logic       tx_valid;
    logic [7:0] tx_data_dout;
    modport spi_wrapper_DUT (
        input  MOSI, SS_n, clk, rst_n,
        output MISO
    );
    modport spi_wrapper_golden_model (
        input  MOSI, SS_n, clk, rst_n,
        output MISO_rf
    );


endinterface : SPI_wrapper_interface