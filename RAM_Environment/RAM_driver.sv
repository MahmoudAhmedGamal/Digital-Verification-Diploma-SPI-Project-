package RAM_driver_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_sequence_item_pkg::*;
    class RAM_driver extends uvm_driver #(RAM_sequence_item);
        `uvm_component_utils(RAM_driver)
        virtual RAM_interface ram_if;
        RAM_sequence_item RAM_driver_item;
        function new(string name = "RAM_driver", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                RAM_driver_item = RAM_sequence_item::type_id::create("RAM_driver_item");
                seq_item_port.get_next_item(RAM_driver_item);
                // Drive the RAM interface signals using RAM_driver_item
                ram_if.rst_n     = RAM_driver_item.rst_n;
                ram_if.din       = RAM_driver_item.din;
                ram_if.rx_valid  = RAM_driver_item.rx_valid;
                @(negedge ram_if.clk);
                // Capture the response signals back into RAM_driver_item
                RAM_driver_item.dout      = ram_if.dout;
                RAM_driver_item.dout_rf   = ram_if.dout_rf;
                RAM_driver_item.tx_valid  = ram_if.tx_valid;
                RAM_driver_item.tx_valid_rf  = ram_if.tx_valid_rf;
                seq_item_port.item_done();

                `uvm_info("RAM_driver", $sformatf("Driving: %s", RAM_driver_item.convert2string()), UVM_LOW)
            end
        endtask
    endclass: RAM_driver
endpackage: RAM_driver_pkg
