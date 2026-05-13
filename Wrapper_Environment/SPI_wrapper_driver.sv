package SPI_wrapper_driver_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_wrapper_sequence_item_pkg::*;
    
    class SPI_wrapper_driver extends uvm_driver #(SPI_wrapper_sequence_item);
        `uvm_component_utils(SPI_wrapper_driver)
        virtual SPI_wrapper_interface spi_wrapper_if;
        SPI_wrapper_sequence_item spi_wrapper_driver_item;
        
        // Internal cycle counter for periodic SS_n        
        function new(string name = "SPI_wrapper_driver", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);            
            forever begin
                spi_wrapper_driver_item = SPI_wrapper_sequence_item::type_id::create("spi_wrapper_driver_item");
                seq_item_port.get_next_item(spi_wrapper_driver_item);
                
                // Drive the SPI interface signals using spi_wrapper_driver_item
                spi_wrapper_if.rst_n   = spi_wrapper_driver_item.rst_n;
                spi_wrapper_if.SS_n    = spi_wrapper_driver_item.SS_n;
                spi_wrapper_if.MOSI    = spi_wrapper_driver_item.MOSI;
                // Wait for a clock edge to simulate timing
                @(negedge spi_wrapper_if.clk);
                
                // Indicate that the item has been processed
                seq_item_port.item_done();
            end
        endtask
    endclass: SPI_wrapper_driver
endpackage: SPI_wrapper_driver_pkg