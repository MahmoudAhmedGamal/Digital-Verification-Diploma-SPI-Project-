package RAM_write_read_sequence_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_sequence_item_pkg::*;
    class RAM_write_read_sequence extends uvm_sequence #(RAM_sequence_item);
        `uvm_object_utils(RAM_write_read_sequence)
        RAM_sequence_item RAM_write_read_item;
        function new(string name = "RAM_write_read_sequence");
            super.new(name);
        endfunction

        task body;
            repeat (1000)begin 
                RAM_write_read_item = RAM_sequence_item::type_id::create("RAM_write_read_item");
                start_item(RAM_write_read_item);
                assert(RAM_write_read_item.randomize());
                finish_item(RAM_write_read_item);
            end
        endtask
    endclass: RAM_write_read_sequence
endpackage: RAM_write_read_sequence_pkg