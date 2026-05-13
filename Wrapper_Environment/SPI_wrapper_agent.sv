package SPI_wrapper_agent_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_wrapper_config_pkg::*;
    import SPI_wrapper_driver_pkg::*;
    import SPI_wrapper_monitor_pkg::*;
    import SPI_wrapper_sequencer_pkg::*;
    import SPI_wrapper_sequence_item_pkg::*;
    class SPI_wrapper_agent extends uvm_agent;
        `uvm_component_utils(SPI_wrapper_agent)
        SPI_wrapper_config spi_wrapper_config;
        SPI_wrapper_driver spi_wrapper_driver;
        SPI_wrapper_monitor spi_wrapper_monitor;
        SPI_wrapper_sequencer spi_wrapper_sequencer;
        uvm_analysis_port #(SPI_wrapper_sequence_item) spi_wrapper_agent_ap;

        function new(string name = "SPI_wrapper_agent", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if(!uvm_config_db #(SPI_wrapper_config)::get(this, "", "SPI_wrapper_CFG", spi_wrapper_config))
                `uvm_fatal("build_phase","AGENT - ERROR OCCURED")
            if(spi_wrapper_config.is_active == UVM_ACTIVE) begin
                spi_wrapper_sequencer = SPI_wrapper_sequencer::type_id::create("SPI_wrapper_sequencer", this);
                spi_wrapper_driver = SPI_wrapper_driver::type_id::create("SPI_wrapper_driver", this);
            end
            spi_wrapper_monitor = SPI_wrapper_monitor::type_id::create("SPI_wrapper_monitor", this);
            spi_wrapper_agent_ap = new("SPI_wrapper_agent_ap", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            if(spi_wrapper_config.is_active == UVM_ACTIVE) begin
                spi_wrapper_driver.spi_wrapper_if = spi_wrapper_config.spi_wrapper_if;
                spi_wrapper_driver.seq_item_port.connect(spi_wrapper_sequencer.seq_item_export);
            end
            spi_wrapper_monitor.spi_wrapper_if = spi_wrapper_config.spi_wrapper_if;
            spi_wrapper_monitor.spi_wrapper_monitor_ap.connect(spi_wrapper_agent_ap);
        endfunction
    endclass: SPI_wrapper_agent
endpackage: SPI_wrapper_agent_pkg