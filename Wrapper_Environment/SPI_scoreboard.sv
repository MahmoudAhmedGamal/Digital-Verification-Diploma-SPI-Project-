package SPI_scoreboard_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_sequence_item_pkg::*;
    class SPI_scoreboard extends uvm_scoreboard;
        `uvm_component_utils(SPI_scoreboard)
        uvm_analysis_export #(SPI_sequence_item) spi_scoreboard_ap_export;
        uvm_tlm_analysis_fifo #(SPI_sequence_item) spi_scoreboard_fifo;
        SPI_sequence_item spi_scoreboard_item;

        integer error_count = 0;
        integer correct_count = 0;

        function new(string name = "SPI_scoreboard", uvm_component parent = null);
            super.new(name, parent);    
        endfunction
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            spi_scoreboard_ap_export = new("spi_scoreboard_ap_export", this);
            spi_scoreboard_fifo = new("spi_scoreboard_fifo", this);
        endfunction
        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            spi_scoreboard_ap_export.connect(spi_scoreboard_fifo.analysis_export);
        endfunction
        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                spi_scoreboard_fifo.get(spi_scoreboard_item);
                if(spi_scoreboard_item.rx_data !== spi_scoreboard_item.rx_data_rf ||spi_scoreboard_item.rx_valid !== spi_scoreboard_item.rx_valid_rf || spi_scoreboard_item.MISO !== spi_scoreboard_item.MISO_rf) begin
                    `uvm_error("Scoreboard", $sformatf("Data Mismatch: Expected Data = 0x%0h, Received Data = 0x%0h, Expected Valid = %0b, Received Valid = %0b , MISO = %0b, MISO_rf = %0b",
                                spi_scoreboard_item.rx_data_rf, spi_scoreboard_item.rx_data, spi_scoreboard_item.rx_valid_rf, spi_scoreboard_item.rx_valid, spi_scoreboard_item.MISO_rf, spi_scoreboard_item.MISO))
                    error_count++;
                end else begin
                    `uvm_info("Scoreboard", $sformatf("Data Match: Data = 0x%0h, Valid = %0b, MISO = %0b", spi_scoreboard_item.rx_data, spi_scoreboard_item.rx_valid, spi_scoreboard_item.MISO), UVM_LOW)
                    correct_count++;
                end
            end
        endtask
        function void report_phase(uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("Scoreboard", $sformatf("Total Correct of SPI Transactions: %0d", correct_count), UVM_LOW)
            `uvm_info("Scoreboard", $sformatf("Total Error   of SPI Transactions: %0d", error_count  ), UVM_LOW)
        endfunction
    endclass: SPI_scoreboard
endpackage: SPI_scoreboard_pkg