package RAM_sequencer_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_sequence_item_pkg::*;
    class RAM_sequencer extends uvm_sequencer #(RAM_sequence_item);
        `uvm_component_utils(RAM_sequencer)
        function new(string name = "RAM_sequencer", uvm_component parent = null);
            super.new(name, parent);
        endfunction
    endclass: RAM_sequencer 
endpackage: RAM_sequencer_pkg