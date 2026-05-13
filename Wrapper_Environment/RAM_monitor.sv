package RAM_monitor_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_sequence_item_pkg::*;
    class RAM_monitor extends uvm_monitor;
        `uvm_component_utils(RAM_monitor)
        virtual RAM_interface ram_if;
        RAM_sequence_item ram_monitor_item;
        uvm_analysis_port #(RAM_sequence_item) ram_monitor_ap;

        function new(string name = "RAM_monitor", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            ram_monitor_ap = new("ram_monitor_ap", this);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            
            forever begin
                ram_monitor_item = RAM_sequence_item::type_id::create("ram_monitor_item");
                @(negedge ram_if.clk);
                // Capture the RAM interface signals
                ram_monitor_item.rst_n     = ram_if.rst_n;
                ram_monitor_item.din       = ram_if.din;
                ram_monitor_item.rx_valid  = ram_if.rx_valid;
                ram_monitor_item.tx_valid  = ram_if.tx_valid;
                ram_monitor_item.dout      = ram_if.dout;
                ram_monitor_item.dout_rf   = ram_if.dout_rf;
                ram_monitor_item.tx_valid_rf  = ram_if.tx_valid_rf;
                ram_monitor_ap.write(ram_monitor_item);
            end
        endtask
    endclass: RAM_monitor
endpackage: RAM_monitor_pkg
