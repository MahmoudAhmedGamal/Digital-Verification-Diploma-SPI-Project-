package RAM_env_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_agent_pkg::*;
    import RAM_config_pkg::*;
    import RAM_scoreboard_pkg::*;
    import RAM_coverage_collector_pkg::*;
    class RAM_env extends uvm_env;
        `uvm_component_utils(RAM_env)
        RAM_agent ram_agent;
        RAM_config ram_config;
        RAM_scoreboard ram_scoreboard;
        RAM_coverage_collector ram_coverage_collector;
        function new(string name = "RAM_env", uvm_component parent = null);
            super.new(name, parent);
        endfunction
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            ram_agent = RAM_agent::type_id::create("ram_agent", this);
            ram_scoreboard = RAM_scoreboard::type_id::create("ram_scoreboard", this);
            ram_coverage_collector = RAM_coverage_collector::type_id::create("ram_coverage_collector", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
                ram_agent.ram_agent_ap.connect(ram_scoreboard.ram_scoreboard_ap_export);
                ram_agent.ram_agent_ap.connect(ram_coverage_collector.ram_coverage_ap_export);
        endfunction
    endclass: RAM_env
endpackage: RAM_env_pkg