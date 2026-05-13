package RAM_write_only_sequence_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_sequence_item_pkg::*;
    class RAM_write_only_sequence extends uvm_sequence #(RAM_sequence_item);
        `uvm_object_utils(RAM_write_only_sequence)
        RAM_sequence_item RAM_write_item;
        function new(string name = "RAM_write_only_sequence");
            super.new(name);
        endfunction

        task body;
            repeat (1000)begin  
                RAM_write_item = RAM_sequence_item::type_id::create("RAM_write_item");
                start_item(RAM_write_item);
                assert(RAM_write_item.randomize());
                finish_item(RAM_write_item);
            end
        endtask
    endclass: RAM_write_only_sequence
endpackage: RAM_write_only_sequence_pkg
