package RAM_read_only_sequence_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_sequence_item_pkg::*;
    class RAM_read_only_sequence extends uvm_sequence #(RAM_sequence_item);
        `uvm_object_utils(RAM_read_only_sequence)
        RAM_sequence_item RAM_read_item;
        function new(string name = "RAM_read_only_sequence");
            super.new(name);
        endfunction

        task body;
            repeat (1000)begin 
                RAM_read_item = RAM_sequence_item::type_id::create("RAM_read_item");
                start_item(RAM_read_item);
                assert(RAM_read_item.randomize());
                finish_item(RAM_read_item);
            end
        endtask
    endclass: RAM_read_only_sequence
endpackage: RAM_read_only_sequence_pkg
