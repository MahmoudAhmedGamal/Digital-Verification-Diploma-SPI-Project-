package SPI_coverage_collector_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_sequence_item_pkg::*;
    import SPI_shared_pkg::*;
    class SPI_coverage_collector extends uvm_component;
        `uvm_component_utils(SPI_coverage_collector)
        uvm_analysis_export #(SPI_sequence_item) spi_coverage_ap_export;
        uvm_tlm_analysis_fifo #(SPI_sequence_item) spi_coverage_fifo;
        SPI_sequence_item spi_coverage_item;
        // Coverage group
        //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
        covergroup spi_coverage_cg;
            rx_data_cp:coverpoint spi_coverage_item.rx_data[9:8]{
                bins rx_data_bins[] = {2'b00, 2'b01, 2'b10, 2'b11};
                bins rx_data_transaction_write_addr[] = (2'b00 => 2'b00),(2'b00 => 2'b01), (2'b00 => 2'b10), (2'b00 => 2'b11);
                bins rx_data_transaction_write_data[] = (2'b11 => 2'b00),(2'b01 => 2'b01), (2'b01 => 2'b10), (2'b01 => 2'b11);
                bins rx_data_transaction_read_addr[]  = (2'b10 => 2'b00),(2'b10 => 2'b01), (2'b10 => 2'b10), (2'b10 => 2'b11);
                bins rx_data_transaction_read_data[]  = (2'b01 => 2'b00),(2'b11 => 2'b01), (2'b11 => 2'b10), (2'b11 => 2'b11);
                ignore_bins rx_data_bins_ignored[] = (2'b00 => 2'b11),(2'b10 => 2'b01),(2'b01 => 2'b10);// Ignore invalid transactions as the 2 bits need to toggle in 2 cycles
            }
            SS_n_cp:coverpoint spi_coverage_item.SS_n{
                bins SS_n_full_transaction     = (1 => 0[*13] => 1);
                bins SS_n_extended_transaction = (1 => 0[*23] => 1);
                bins SS_n_start_transaction    = (1 => 0);
            }
            MOSI_cp:coverpoint spi_coverage_item.MOSI {
                bins MOSI_write_Address = (0 => 0 => 0);
                bins MOSI_write_data    = (0 => 0 => 1);
                bins MOSI_read_address  = (1 => 1 => 0);
                bins MOSI_read_data     = (1 => 1 => 1);
            }
            cross_SS_n_MOSI: cross  SS_n_cp, MOSI_cp {
                bins SS_n_MOSI_write_Address_full = binsof(SS_n_cp.SS_n_full_transaction) && binsof(MOSI_cp.MOSI_write_Address);
                bins SS_n_MOSI_write_data_full    = binsof(SS_n_cp.SS_n_full_transaction) && binsof(MOSI_cp.MOSI_write_data);
                bins SS_n_MOSI_read_address_full  = binsof(SS_n_cp.SS_n_full_transaction) && binsof(MOSI_cp.MOSI_read_address);
                bins SS_n_MOSI_read_data_extended  = binsof(SS_n_cp.SS_n_extended_transaction) && binsof(MOSI_cp.MOSI_read_data);
                option.cross_auto_bin_max = 0; // prevent auto bins
            }
        endgroup: spi_coverage_cg
        function new(string name = "SPI_coverage_collector", uvm_component parent = null);
            super.new(name, parent);
            spi_coverage_cg = new();
        endfunction
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            spi_coverage_ap_export = new("spi_coverage_ap_export", this);
            spi_coverage_fifo = new("spi_coverage_fifo", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            spi_coverage_ap_export.connect(spi_coverage_fifo.analysis_export);
        endfunction
        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                spi_coverage_fifo.get(spi_coverage_item);
                spi_coverage_cg.sample();
            end
        endtask
    endclass: SPI_coverage_collector
endpackage: SPI_coverage_collector_pkg
