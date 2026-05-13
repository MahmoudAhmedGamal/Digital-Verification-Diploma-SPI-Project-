package RAM_scoreboard_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_sequence_item_pkg::*;
    class RAM_scoreboard extends uvm_scoreboard;
        `uvm_component_utils(RAM_scoreboard)
        uvm_analysis_export #(RAM_sequence_item) ram_scoreboard_ap_export;
        uvm_tlm_analysis_fifo #(RAM_sequence_item) ram_scoreboard_fifo;
        RAM_sequence_item ram_scoreboard_item;

        integer error_count = 0;
        integer correct_count = 0;

        function new(string name = "RAM_scoreboard", uvm_component parent = null);
            super.new(name, parent);    
        endfunction
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            ram_scoreboard_ap_export = new("ram_scoreboard_ap_export", this);
            ram_scoreboard_fifo = new("ram_scoreboard_fifo", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            ram_scoreboard_ap_export.connect(ram_scoreboard_fifo.analysis_export);
        endfunction
        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                ram_scoreboard_fifo.get(ram_scoreboard_item);
                if(ram_scoreboard_item.dout !== ram_scoreboard_item.dout_rf ||ram_scoreboard_item.tx_valid !== ram_scoreboard_item.tx_valid_rf) begin
                    `uvm_error("Scoreboard", $sformatf("Data Mismatch: Expected Data = 0x%0h, Received Data = 0x%0h, Expected Valid = %0b, Received Valid = %0b",
                                ram_scoreboard_item.dout_rf, ram_scoreboard_item.dout, ram_scoreboard_item.tx_valid_rf, ram_scoreboard_item.tx_valid))
                    error_count++;
                end else begin
                    `uvm_info("Scoreboard", $sformatf("Data Match: Data = 0x%0h, Valid = %0b", ram_scoreboard_item.dout, ram_scoreboard_item.tx_valid), UVM_LOW)
                    correct_count++;
                end
            end
        endtask
        function void report_phase(uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("Scoreboard", $sformatf("Total Correct of RAM Transactions: %0d", correct_count), UVM_LOW)
            `uvm_info("Scoreboard", $sformatf("Total Error   of RAM Transactions: %0d", error_count  ), UVM_LOW)
        endfunction
    endclass: RAM_scoreboard
endpackage: RAM_scoreboard_pkg