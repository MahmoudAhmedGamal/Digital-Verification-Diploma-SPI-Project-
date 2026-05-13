package RAM_sequence_item_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    parameter WRITE_ADDR = 2'b00;
    parameter WRITE_DATA = 2'b01;
    parameter READ_ADDR = 2'b10;
    parameter READ_DATA = 2'b11;
            bit [1:0] post_din; // to hold the value of din after randomization

    class RAM_sequence_item extends uvm_sequence_item;
        `uvm_object_utils(RAM_sequence_item)
        bit rst_n;
        logic [9:0] din;
        logic rx_valid;
        logic [7:0] dout,dout_rf;
        logic tx_valid, tx_valid_rf;
        function new(string name = "RAM_sequence_item");
            super.new(name);
        endfunction

    endclass: RAM_sequence_item
endpackage: RAM_sequence_item_pkg