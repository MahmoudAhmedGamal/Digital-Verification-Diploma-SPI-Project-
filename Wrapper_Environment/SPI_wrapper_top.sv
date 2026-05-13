import uvm_pkg::*;
`include "uvm_macros.svh"
import SPI_wrapper_test_pkg::*;
module SPI_wrapper_top ();

    bit clk;
    initial begin
        forever #1 clk = ~clk;
    end    

    SPI_wrapper_interface SPI_wrapper_if(clk);
    SPI_interface SPI_if(clk);
    RAM_interface ram_if(clk);


    WRAPPER spi_wrapper_DUT (
        .MOSI(SPI_wrapper_if.MOSI),
        .MISO(SPI_wrapper_if.MISO),
        .SS_n(SPI_wrapper_if.SS_n),
        .clk(SPI_wrapper_if.clk),
        .rst_n(SPI_wrapper_if.rst_n)
    );
    SPI_wrapper_golden spi_wrapper_golden_model (
        .MOSI(SPI_wrapper_if.MOSI),
        .MISO(SPI_wrapper_if.MISO_rf),
        .SS_n(SPI_wrapper_if.SS_n),
        .clk(SPI_wrapper_if.clk),
        .rst_n(SPI_wrapper_if.rst_n)
    );
    assign SPI_if.MOSI = spi_wrapper_DUT.MOSI;
    assign SPI_if.SS_n = spi_wrapper_DUT.SS_n;
    assign SPI_if.rst_n = spi_wrapper_DUT.rst_n;
    assign SPI_if.MISO = spi_wrapper_DUT.MISO;
    assign SPI_if.tx_data = spi_wrapper_DUT.tx_data_dout;
    assign SPI_if.tx_valid = spi_wrapper_DUT.tx_valid;
    assign SPI_if.rx_data = spi_wrapper_DUT.rx_data_din;
    assign SPI_if.rx_valid = spi_wrapper_DUT.rx_valid;
    assign SPI_if.rx_data_rf = spi_wrapper_golden_model.rx_data;
    assign SPI_if.rx_valid_rf = spi_wrapper_golden_model.rx_valid;
    assign SPI_if.MISO_rf = spi_wrapper_golden_model.MISO;

    assign ram_if.rst_n = spi_wrapper_DUT.rst_n;
    assign ram_if.din = spi_wrapper_DUT.rx_data_din;
    assign ram_if.rx_valid = spi_wrapper_DUT.rx_valid;
    assign ram_if.dout = spi_wrapper_DUT.tx_data_dout;
    assign ram_if.tx_valid = spi_wrapper_DUT.tx_valid;
    assign ram_if.dout_rf = spi_wrapper_golden_model.tx_data;
    assign ram_if.tx_valid_rf = spi_wrapper_golden_model.tx_valid;

    assign SPI_wrapper_if.rx_data_din = spi_wrapper_DUT.rx_data_din;
    assign SPI_wrapper_if.rx_valid = spi_wrapper_DUT.rx_valid;
    assign SPI_wrapper_if.tx_data_dout = spi_wrapper_DUT.tx_data_dout;
    assign SPI_wrapper_if.tx_valid = spi_wrapper_DUT.tx_valid;

    bind RAM RAM_sva ram_sva_inst(
        .clk(ram_if.clk),
        .rst_n(ram_if.rst_n),
        .din(ram_if.din),
        .rx_valid(ram_if.rx_valid),
        .dout(ram_if.dout),
        .tx_valid(ram_if.tx_valid)
    );
    bind SLAVE SPI_sva spi_sva_inst(
        .MOSI(SPI_if.MOSI),
        .MISO(SPI_if.MISO),
        .SS_n(SPI_if.SS_n),
        .clk(SPI_if.clk),
        .rst_n(SPI_if.rst_n),
        .rx_data(SPI_if.rx_data),
        .rx_valid(SPI_if.rx_valid),
        .tx_data(SPI_if.tx_data),
        .tx_valid(SPI_if.tx_valid)
    );
    bind WRAPPER SPI_wrapper_sva spi_wrapper_sva_inst(
        .MOSI(SPI_wrapper_if.MOSI),
        .MISO(SPI_wrapper_if.MISO),
        .SS_n(SPI_wrapper_if.SS_n),
        .clk(SPI_wrapper_if.clk),
        .rst_n(SPI_wrapper_if.rst_n)
    );

    initial begin
        uvm_config_db #(virtual SPI_wrapper_interface)::set(null, "uvm_test_top", "SPI_wrapper_IF", SPI_wrapper_if);
        uvm_config_db #(virtual SPI_interface)::set(null, "uvm_test_top", "SPI_IF", SPI_if);
        uvm_config_db #(virtual RAM_interface)::set(null, "uvm_test_top", "RAM_IF", ram_if);
        run_test("SPI_wrapper_test");
    end
endmodule : SPI_wrapper_top

