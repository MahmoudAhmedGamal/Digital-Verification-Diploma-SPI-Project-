package SPI_slave_config_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh" 

    class SPI_slave_cfg extends uvm_object;
        `uvm_object_utils(SPI_slave_cfg)
        virtual SPI_slave_if SPI_vif;

        function new(string name = "SPI_slave_cfg");
            super.new(name);
        endfunction : new

        
    endclass : SPI_slave_cfg
endpackage