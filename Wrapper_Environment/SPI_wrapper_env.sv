package SPI_wrapper_env_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_wrapper_agent_pkg::*;
    import SPI_wrapper_config_pkg::*;
    import SPI_wrapper_scoreboard_pkg::*;
    import SPI_wrapper_coverage_collector_pkg::*;
    class SPI_wrapper_env extends uvm_env;
        `uvm_component_utils(SPI_wrapper_env)
        SPI_wrapper_agent spi_wrapper_agent;
        SPI_wrapper_config spi_wrapper_config;
        SPI_wrapper_scoreboard spi_wrapper_scoreboard;
        SPI_wrapper_coverage_collector spi_wrapper_coverage_collector;
        function new(string name = "SPI_wrapper_env", uvm_component parent = null);
            super.new(name, parent);
        endfunction
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            spi_wrapper_agent = SPI_wrapper_agent::type_id::create("spi_wrapper_agent", this);
            spi_wrapper_scoreboard = SPI_wrapper_scoreboard::type_id::create("spi_wrapper_scoreboard", this);
            spi_wrapper_coverage_collector = SPI_wrapper_coverage_collector::type_id::create("spi_wrapper_coverage_collector", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
                spi_wrapper_agent.spi_wrapper_agent_ap.connect(spi_wrapper_scoreboard.spi_wrapper_scoreboard_ap_export);
                spi_wrapper_agent.spi_wrapper_agent_ap.connect(spi_wrapper_coverage_collector.spi_wrapper_coverage_ap_export);
        endfunction
    endclass: SPI_wrapper_env
endpackage: SPI_wrapper_env_pkg