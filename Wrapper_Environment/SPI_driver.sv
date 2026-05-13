package SPI_driver_pkg;
    import uvm_pkg::*;
    import SPI_shared_pkg::*;
    `include "uvm_macros.svh"
    import SPI_sequence_item_pkg::*;
    
    class SPI_driver extends uvm_driver #(SPI_sequence_item);
        `uvm_component_utils(SPI_driver)
        virtual SPI_interface spi_if;
        SPI_sequence_item spi_driver_item;
        
        // Internal cycle counter for periodic SS_n        
        function new(string name = "SPI_driver", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);            
            forever begin
                spi_driver_item = SPI_sequence_item::type_id::create("spi_driver_item");
                seq_item_port.get_next_item(spi_driver_item);
                
                // Drive the SPI interface signals using spi_driver_item
                spi_if.rst_n   = spi_driver_item.rst_n;
                spi_if.SS_n    = spi_driver_item.SS_n;
                spi_if.tx_data = spi_driver_item.tx_data;
                spi_if.tx_valid= spi_driver_item.tx_valid;
                spi_if.MOSI    = spi_driver_item.MOSI;
                // Wait for a clock edge to simulate timing
                @(negedge spi_if.clk);
                
                // Indicate that the item has been processed
                seq_item_port.item_done();
            end
        endtask
    endclass: SPI_driver
endpackage: SPI_driver_pkg