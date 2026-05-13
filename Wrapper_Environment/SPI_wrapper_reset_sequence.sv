package SPI_wrapper_reset_sequence_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_wrapper_sequence_item_pkg::*;
    class SPI_wrapper_reset_sequence extends uvm_sequence #(SPI_wrapper_sequence_item);
        `uvm_object_utils(SPI_wrapper_reset_sequence)
        SPI_wrapper_sequence_item spi_wrapper_reset_item;
        function new(string name = "SPI_wrapper_reset_sequence");
            super.new(name);
        endfunction

        task body;
            spi_wrapper_reset_item = SPI_wrapper_sequence_item::type_id::create("spi_wrapper_reset_item");
            start_item(spi_wrapper_reset_item);
            spi_wrapper_reset_item.rst_n = 0;
            spi_wrapper_reset_item.SS_n = 1;
            spi_wrapper_reset_item.MOSI = 0;
            finish_item(spi_wrapper_reset_item);
        endtask
    endclass: SPI_wrapper_reset_sequence
endpackage: SPI_wrapper_reset_sequence_pkg
            