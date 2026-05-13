package SPI_sequence_item_pkg;
    import uvm_pkg::*;
    import SPI_shared_pkg::*;
    `include "uvm_macros.svh"


    class SPI_sequence_item extends uvm_sequence_item;
       `uvm_object_utils(SPI_sequence_item)
        rand logic [7:0] tx_data;
        rand logic tx_valid;
        rand logic rst_n;
        rand logic SS_n;
        logic MOSI;
        logic [9:0] rx_data,rx_data_rf;
        logic rx_valid,rx_valid_rf;
        logic MISO,MISO_rf;
        logic SS_n_post = 1'b1;
        rand bit[0:10] mosi_bits;
        int bit_index = 0; 

        function new(string name = "SPI_sequence_item");
            super.new(name);
        endfunction
    endclass : SPI_sequence_item
endpackage : SPI_sequence_item_pkg
