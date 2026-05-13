package SPI_main_sequence_pkg;
    import uvm_pkg::*;
    import SPI_shared_pkg::*;
    `include "uvm_macros.svh"
    import SPI_sequence_item_pkg::*;
    class SPI_main_sequence extends uvm_sequence #(SPI_sequence_item);
        `uvm_object_utils(SPI_main_sequence)
        SPI_sequence_item spi_write_item;
        function new(string name = "SPI_main_sequence");
            super.new(name);
        endfunction

         task body ;
            spi_write_item= SPI_sequence_item::type_id::create("spi_write_item");

        repeat(1000) begin
            start_item(spi_write_item);
            assert (spi_write_item.randomize());
            finish_item(spi_write_item);
        end
        endtask
    endclass: SPI_main_sequence
endpackage: SPI_main_sequence_pkg
