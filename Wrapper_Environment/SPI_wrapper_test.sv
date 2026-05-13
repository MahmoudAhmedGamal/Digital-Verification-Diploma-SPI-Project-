package SPI_wrapper_test_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import SPI_wrapper_env_pkg::*;
    import SPI_env_pkg::*;
    import RAM_env_pkg::*;

    import SPI_wrapper_config_pkg::*;
    import SPI_config_pkg::*;
    import RAM_config_pkg::*;

    import SPI_wrapper_reset_sequence_pkg::*;
    import SPI_wrapper_write_only_sequence_pkg::*;
    import SPI_wrapper_read_only_sequence_pkg::*;
    import SPI_wrapper_write_read_sequence_pkg::*;

    class SPI_wrapper_test extends uvm_test;
        `uvm_component_utils(SPI_wrapper_test)
        virtual SPI_wrapper_interface spi_wrapper_if;
        SPI_wrapper_env spi_wrapper_env;
        SPI_env spi_env;
        RAM_env ram_env;
        SPI_wrapper_config spi_wrapper_config;
        SPI_config spi_config;
        RAM_config ram_config;
        SPI_wrapper_reset_sequence spi_wrapper_reset_seq;
        SPI_wrapper_write_only_sequence spi_wrapper_write_only_seq;
        SPI_wrapper_read_only_sequence spi_wrapper_read_only_seq;
        SPI_wrapper_write_read_sequence spi_wrapper_write_read_seq;

        function new(string name = "SPI_wrapper_test", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            spi_wrapper_env = SPI_wrapper_env::type_id::create("spi_wrapper_env", this);
            spi_env = SPI_env::type_id::create("spi_env", this);
            ram_env = RAM_env::type_id::create("ram_env", this);
            spi_wrapper_config = SPI_wrapper_config::type_id::create("spi_wrapper_config");
            spi_config = SPI_config::type_id::create("spi_config");
            ram_config = RAM_config::type_id::create("ram_config");
            spi_wrapper_reset_seq = SPI_wrapper_reset_sequence::type_id::create("spi_wrapper_reset_seq");
            spi_wrapper_write_only_seq = SPI_wrapper_write_only_sequence::type_id::create("spi_wrapper_write_only_seq");
            spi_wrapper_read_only_seq = SPI_wrapper_read_only_sequence::type_id::create("spi_wrapper_read_only_seq");
            spi_wrapper_write_read_seq = SPI_wrapper_write_read_sequence::type_id::create("spi_wrapper_write_read_seq");
            if(!uvm_config_db #(virtual SPI_wrapper_interface)::get(this,"","SPI_wrapper_IF",spi_wrapper_config.spi_wrapper_if))
                `uvm_fatal("build_phase","TEST - ERROR OCCURED")
            if(!uvm_config_db #(virtual SPI_interface)::get(this,"","SPI_IF",spi_config.spi_if))
                `uvm_fatal("build_phase","TEST - ERROR OCCURED")
            if(!uvm_config_db #(virtual RAM_interface)::get(this,"","RAM_IF",ram_config.ram_if))
                `uvm_fatal("build_phase","TEST - ERROR OCCURED")
            spi_wrapper_config.is_active = UVM_ACTIVE;
            spi_config.is_active = UVM_PASSIVE;
            ram_config.is_active = UVM_PASSIVE;
            uvm_config_db#(SPI_wrapper_config)::set(this, "spi_wrapper_env.*", "SPI_wrapper_CFG", spi_wrapper_config);
            uvm_config_db#(SPI_config)::set(this, "spi_env.*", "SPI_CFG", spi_config);
            uvm_config_db#(RAM_config)::set(this, "ram_env.*", "RAM_CFG", ram_config);

        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            `uvm_info("run_phase", "reset sequence Starting", UVM_LOW)
            spi_wrapper_reset_seq.start(spi_wrapper_env.spi_wrapper_agent.spi_wrapper_sequencer);
            `uvm_info("run_phase", "reset sequence Completed", UVM_LOW)

            `uvm_info("run_phase", "write only sequence Starting", UVM_LOW)
            spi_wrapper_write_only_seq.start(spi_wrapper_env.spi_wrapper_agent.spi_wrapper_sequencer);
            `uvm_info("run_phase", "write only sequence Completed", UVM_LOW)

            `uvm_info("run_phase", "read only sequence Starting", UVM_LOW)
            spi_wrapper_read_only_seq.start(spi_wrapper_env.spi_wrapper_agent.spi_wrapper_sequencer);
            `uvm_info("run_phase", "read only sequence Completed", UVM_LOW)

            `uvm_info("run_phase", "write read sequence Starting", UVM_LOW)
            spi_wrapper_write_read_seq.start(spi_wrapper_env.spi_wrapper_agent.spi_wrapper_sequencer);
            `uvm_info("run_phase", "write read sequence Completed", UVM_LOW)

            `uvm_info("run_phase", "All sequences Completed", UVM_LOW)
            phase.drop_objection(this);
        endtask

    endclass: SPI_wrapper_test
endpackage: SPI_wrapper_test_pkg