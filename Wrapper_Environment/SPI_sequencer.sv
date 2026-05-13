package SPI_sequencer_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_sequence_item_pkg::*;
    class SPI_sequencer extends uvm_sequencer #(SPI_sequence_item);
        `uvm_component_utils(SPI_sequencer)
        function new(string name = "SPI_sequencer", uvm_component parent = null);
            super.new(name, parent);
        endfunction
    endclass: SPI_sequencer 
endpackage: SPI_sequencer_pkg