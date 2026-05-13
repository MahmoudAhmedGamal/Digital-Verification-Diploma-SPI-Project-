package SPI_wrapper_coverage_collector_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_wrapper_sequence_item_pkg::*;

    class SPI_wrapper_coverage_collector extends uvm_component;
        `uvm_component_utils(SPI_wrapper_coverage_collector)
        uvm_analysis_export #(SPI_wrapper_sequence_item) spi_wrapper_coverage_ap_export;
        uvm_tlm_analysis_fifo #(SPI_wrapper_sequence_item) spi_wrapper_coverage_fifo;
        SPI_wrapper_sequence_item spi_wrapper_coverage_item;
        // Coverage group
        //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
        covergroup spi_wrapper_coverage_cg;
            SS_n_cp:coverpoint spi_wrapper_coverage_item.SS_n{
                bins SS_n_full_transaction     = (1 => 0[*13] => 1);
                bins SS_n_extended_transaction = (1 => 0[*23] => 1);
                bins SS_n_start_transaction    = (1 => 0);
                bins SS_n_end_transaction      = (0 => 1);
                bins SS_n_1                 = {1};
                bins SS_n_0                 = {0};
            }

        endgroup: spi_wrapper_coverage_cg
        function new(string name = "SPI_wrapper_coverage_collector", uvm_component parent = null);
            super.new(name, parent);
            spi_wrapper_coverage_cg = new();
        endfunction
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            spi_wrapper_coverage_ap_export = new("spi_wrapper_coverage_ap_export", this);
            spi_wrapper_coverage_fifo = new("spi_wrapper_coverage_fifo", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            spi_wrapper_coverage_ap_export.connect(spi_wrapper_coverage_fifo.analysis_export);
        endfunction
        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                spi_wrapper_coverage_fifo.get(spi_wrapper_coverage_item);
                spi_wrapper_coverage_cg.sample();
            end
        endtask
    endclass: SPI_wrapper_coverage_collector
endpackage: SPI_wrapper_coverage_collector_pkg
