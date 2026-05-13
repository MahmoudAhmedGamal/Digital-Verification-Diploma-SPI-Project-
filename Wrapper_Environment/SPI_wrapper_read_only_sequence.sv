package SPI_wrapper_read_only_sequence_pkg;
    import uvm_pkg::*;
    import SPI_wrapper_shared_pkg::*;
    `include "uvm_macros.svh"
    import SPI_wrapper_sequence_item_pkg::*;
    class SPI_wrapper_read_only_sequence extends uvm_sequence #(SPI_wrapper_sequence_item);
        `uvm_object_utils(SPI_wrapper_read_only_sequence)
        SPI_wrapper_sequence_item spi_wrapper_read_only_item;
        function new(string name = "SPI_wrapper_read_only_sequence");
            super.new(name);
        endfunction

         task body ;
            spi_wrapper_read_only_item= SPI_wrapper_sequence_item::type_id::create("spi_wrapper_read_only_item");
            repeat(2000) begin
                start_item(spi_wrapper_read_only_item);
                if(cycle_count_all == 0 && (spi_wrapper_read_only_item.mosi_bits[0:2] inside {WR_ADDR, WR_DATA, RD_ADDR})
                || cycle_count_read == 0 && (spi_wrapper_read_only_item.mosi_bits[0:2] inside {RD_DATA})) begin
                    spi_wrapper_read_only_item.write_only_c.constraint_mode(0);
                    spi_wrapper_read_only_item.read_only_c.constraint_mode(1);
                    spi_wrapper_read_only_item.read_write_c.constraint_mode(0);
                    spi_wrapper_read_only_item.mosi_bits.rand_mode(1);
        
                end
                else begin
                    spi_wrapper_read_only_item.write_only_c.constraint_mode(0);
                    spi_wrapper_read_only_item.read_only_c.constraint_mode(0);
                    spi_wrapper_read_only_item.read_write_c.constraint_mode(0);
                    spi_wrapper_read_only_item.mosi_bits.rand_mode(0);
                    
                end
                assert (spi_wrapper_read_only_item.randomize());
                finish_item(spi_wrapper_read_only_item);
            end
        endtask
    endclass: SPI_wrapper_read_only_sequence
endpackage: SPI_wrapper_read_only_sequence_pkg
