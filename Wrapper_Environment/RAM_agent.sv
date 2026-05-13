package RAM_agent_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_config_pkg::*;
    import RAM_driver_pkg::*;
    import RAM_monitor_pkg::*;
    import RAM_sequencer_pkg::*;
    import RAM_sequence_item_pkg::*;
    class RAM_agent extends uvm_agent;
        `uvm_component_utils(RAM_agent)
        RAM_config ram_config;
        RAM_driver ram_driver;
        RAM_monitor ram_monitor;
        RAM_sequencer ram_sequencer;
        uvm_analysis_port #(RAM_sequence_item) ram_agent_ap;

        function new(string name = "RAM_agent", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if(!uvm_config_db #(RAM_config)::get(this, "", "RAM_CFG", ram_config))
                `uvm_fatal("build_phase","AGENT - ERROR OCCURED")
            if(ram_config.is_active == UVM_ACTIVE) begin
                ram_sequencer = RAM_sequencer::type_id::create("ram_sequencer", this);
                ram_driver = RAM_driver::type_id::create("ram_driver", this);
            end
            ram_monitor = RAM_monitor::type_id::create("ram_monitor", this);
            ram_agent_ap = new("ram_agent_ap", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            if(ram_config.is_active == UVM_ACTIVE) begin
                ram_driver.ram_if = ram_config.ram_if;
                ram_driver.seq_item_port.connect(ram_sequencer.seq_item_export);
            end
            ram_monitor.ram_if = ram_config.ram_if;
            ram_monitor.ram_monitor_ap.connect(ram_agent_ap);
        endfunction
    endclass: RAM_agent
endpackage: RAM_agent_pkg