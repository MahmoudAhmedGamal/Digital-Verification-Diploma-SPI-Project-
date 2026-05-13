package RAM_reset_sequence_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_sequence_item_pkg::*;
    class RAM_reset_sequence extends uvm_sequence #(RAM_sequence_item);
        `uvm_object_utils(RAM_reset_sequence)
        RAM_sequence_item RAM_reset_item;
        function new(string name = "RAM_reset_sequence");
            super.new(name);
        endfunction

        task body;
            RAM_reset_item = RAM_sequence_item::type_id::create("RAM_reset_item");
            start_item(RAM_reset_item);
            RAM_reset_item.rst_n = 0;
            RAM_reset_item.din = '0;
            RAM_reset_item.rx_valid = 0;
            finish_item(RAM_reset_item);
        endtask
    endclass: RAM_reset_sequence
endpackage: RAM_reset_sequence_pkg
            