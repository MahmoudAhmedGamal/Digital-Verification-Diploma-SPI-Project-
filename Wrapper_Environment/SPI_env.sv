package SPI_env_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_agent_pkg::*;
    import SPI_config_pkg::*;
    import SPI_scoreboard_pkg::*;
    import SPI_coverage_collector_pkg::*;
    class SPI_env extends uvm_env;
        `uvm_component_utils(SPI_env)
        SPI_agent spi_agent;
        SPI_config spi_config;
        SPI_scoreboard spi_scoreboard;
        SPI_coverage_collector spi_coverage_collector;
        function new(string name = "SPI_env", uvm_component parent = null);
            super.new(name, parent);
        endfunction
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            spi_agent = SPI_agent::type_id::create("spi_agent", this);
            spi_scoreboard = SPI_scoreboard::type_id::create("spi_scoreboard", this);
            spi_coverage_collector = SPI_coverage_collector::type_id::create("spi_coverage_collector", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
                spi_agent.spi_agent_ap.connect(spi_scoreboard.spi_scoreboard_ap_export);
                spi_agent.spi_agent_ap.connect(spi_coverage_collector.spi_coverage_ap_export);
        endfunction
    endclass: SPI_env
endpackage: SPI_env_pkg