package SPI_wrapper_monitor_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_wrapper_sequence_item_pkg::*;
    class SPI_wrapper_monitor extends uvm_monitor;
        `uvm_component_utils(SPI_wrapper_monitor)
        virtual SPI_wrapper_interface spi_wrapper_if;
        SPI_wrapper_sequence_item spi_wrapper_monitor_item;
        uvm_analysis_port #(SPI_wrapper_sequence_item) spi_wrapper_monitor_ap;

        function new(string name = "SPI_wrapper_monitor", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            spi_wrapper_monitor_ap = new("spi_wrapper_monitor_ap", this);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            
            forever begin
                spi_wrapper_monitor_item = SPI_wrapper_sequence_item::type_id::create("spi_wrapper_monitor_item");
                @(negedge spi_wrapper_if.clk);
                // Capture the SPI interface signals
                spi_wrapper_monitor_item.rst_n    = spi_wrapper_if.rst_n;
                spi_wrapper_monitor_item.SS_n     = spi_wrapper_if.SS_n;
                spi_wrapper_monitor_item.MISO     = spi_wrapper_if.MISO;
                spi_wrapper_monitor_item.MOSI     = spi_wrapper_if.MOSI;
                spi_wrapper_monitor_item.MISO_rf      = spi_wrapper_if.MISO_rf;

                spi_wrapper_monitor_ap.write(spi_wrapper_monitor_item);
            end
        endtask
    endclass: SPI_wrapper_monitor
endpackage: SPI_wrapper_monitor_pkg
