package SPI_monitor_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_sequence_item_pkg::*;
    class SPI_monitor extends uvm_monitor;
        `uvm_component_utils(SPI_monitor)
        virtual SPI_interface spi_if;
        SPI_sequence_item spi_monitor_item;
        uvm_analysis_port #(SPI_sequence_item) spi_monitor_ap;

        function new(string name = "SPI_monitor", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            spi_monitor_ap = new("spi_monitor_ap", this);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            
            forever begin
                spi_monitor_item = SPI_sequence_item::type_id::create("spi_monitor_item");
                @(negedge spi_if.clk);
                // Capture the SPI interface signals
                spi_monitor_item.rst_n    = spi_if.rst_n;
                spi_monitor_item.SS_n     = spi_if.SS_n;
                spi_monitor_item.MISO     = spi_if.MISO;
                spi_monitor_item.MOSI     = spi_if.MOSI;
                spi_monitor_item.tx_data  = spi_if.tx_data;
                spi_monitor_item.tx_valid = spi_if.tx_valid;
                spi_monitor_item.rx_data  = spi_if.rx_data;
                spi_monitor_item.rx_valid = spi_if.rx_valid;
                spi_monitor_item.rx_data_rf  = spi_if.rx_data_rf;
                spi_monitor_item.rx_valid_rf = spi_if.rx_valid_rf;
                spi_monitor_item.MISO_rf      = spi_if.MISO_rf;

                spi_monitor_ap.write(spi_monitor_item);
            end
        endtask
    endclass: SPI_monitor
endpackage: SPI_monitor_pkg
