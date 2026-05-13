package SPI_reset_sequence_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_sequence_item_pkg::*;
    class SPI_reset_sequence extends uvm_sequence #(SPI_sequence_item);
        `uvm_object_utils(SPI_reset_sequence)
        SPI_sequence_item spi_reset_item;
        function new(string name = "SPI_reset_sequence");
            super.new(name);
        endfunction

        task body;
            spi_reset_item = SPI_sequence_item::type_id::create("spi_reset_item");
            start_item(spi_reset_item);
            spi_reset_item.rst_n = 0;
            spi_reset_item.SS_n = 1;
            spi_reset_item.MOSI = 0;
            spi_reset_item.tx_data = 8'h00;
            spi_reset_item.tx_valid = 0;
            finish_item(spi_reset_item);
        endtask
    endclass: SPI_reset_sequence
endpackage: SPI_reset_sequence_pkg
            