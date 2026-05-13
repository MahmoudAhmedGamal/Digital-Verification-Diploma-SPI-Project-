package SPI_agent_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_config_pkg::*;
    import SPI_driver_pkg::*;
    import SPI_monitor_pkg::*;
    import SPI_sequencer_pkg::*;
    import SPI_sequence_item_pkg::*;
    class SPI_agent extends uvm_agent;
        `uvm_component_utils(SPI_agent)
        SPI_config spi_config;
        SPI_driver spi_driver;
        SPI_monitor spi_monitor;
        SPI_sequencer spi_sequencer;
        uvm_analysis_port #(SPI_sequence_item) spi_agent_ap;

        function new(string name = "SPI_agent", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if(!uvm_config_db #(SPI_config)::get(this, "", "SPI_CFG", spi_config))
                `uvm_fatal("build_phase","AGENT - ERROR OCCURED")
            if(spi_config.is_active == UVM_ACTIVE) begin
                spi_sequencer = SPI_sequencer::type_id::create("SPI_sequencer", this);
                spi_driver = SPI_driver::type_id::create("SPI_driver", this);
            end
            spi_monitor = SPI_monitor::type_id::create("SPI_monitor", this);
            spi_agent_ap = new("SPI_agent_ap", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            if(spi_config.is_active == UVM_ACTIVE) begin
                spi_driver.spi_if = spi_config.spi_if;
                spi_driver.seq_item_port.connect(spi_sequencer.seq_item_export);
            end
            spi_monitor.spi_if = spi_config.spi_if;
            spi_monitor.spi_monitor_ap.connect(spi_agent_ap);
        endfunction
    endclass: SPI_agent
endpackage: SPI_agent_pkg