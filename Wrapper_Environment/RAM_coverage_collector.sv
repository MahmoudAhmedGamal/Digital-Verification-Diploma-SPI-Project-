package RAM_coverage_collector_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_sequence_item_pkg::*;
    parameter WRITE_ADDR = 2'b00;
    parameter WRITE_DATA = 2'b01;
    parameter READ_ADDR = 2'b10;
    parameter READ_DATA = 2'b11;

    class RAM_coverage_collector extends uvm_component;
        `uvm_component_utils(RAM_coverage_collector)
        uvm_analysis_export #(RAM_sequence_item) ram_coverage_ap_export;
        uvm_tlm_analysis_fifo #(RAM_sequence_item) ram_coverage_fifo;
        RAM_sequence_item ram_coverage_item;

        covergroup ram_coverage_cg;
            din_cp:coverpoint ram_coverage_item.din[9:8] {
                bins din_bins[] = {WRITE_ADDR, WRITE_DATA, READ_ADDR, READ_DATA};
                bins write_transaction = (WRITE_DATA => WRITE_ADDR);
                bins read_transaction  = (READ_DATA  => READ_ADDR);
                bins write_read_transaction = (WRITE_ADDR[*14] => WRITE_DATA[*13] => READ_DATA => READ_ADDR[*14] => READ_DATA[*24]);
            }
            rx_valid_cp:coverpoint ram_coverage_item.rx_valid {
                bins rx_valid_bins_0 = {0};
                bins rx_valid_bins_1 = {1};
            }
            tx_valid_cp:coverpoint ram_coverage_item.tx_valid {
                bins tx_valid_bins_0 = {0};
                bins tx_valid_bins_1 = {1};
            }
            din_cp_rx_valid_cp:cross din_cp, rx_valid_cp {
                bins din_rx_valid_bins = binsof(din_cp.din_bins) && binsof(rx_valid_cp.rx_valid_bins_1);
                option.cross_auto_bin_max = 0; // prevent auto bins
            }
            din_cp_tx_valid_cp:cross din_cp, tx_valid_cp {
                bins din_tx_valid_bins = binsof(din_cp.din_bins) intersect{READ_DATA} && binsof(tx_valid_cp.tx_valid_bins_1);
                option.cross_auto_bin_max = 0; // prevent auto bins
            }
        endgroup: ram_coverage_cg
        function new(string name = "RAM_coverage_collector", uvm_component parent = null);
            super.new(name, parent);
            ram_coverage_cg = new();
        endfunction
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            ram_coverage_ap_export = new("ram_coverage_ap_export", this);
            ram_coverage_fifo = new("ram_coverage_fifo", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            ram_coverage_ap_export.connect(ram_coverage_fifo.analysis_export);
        endfunction
        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                ram_coverage_fifo.get(ram_coverage_item);
                ram_coverage_cg.sample();
            end
        endtask
    endclass: RAM_coverage_collector
endpackage: RAM_coverage_collector_pkg
