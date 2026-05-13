package RAM_test_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import RAM_env_pkg::*;
    import RAM_config_pkg::*;
    import RAM_reset_sequence_pkg::*;
    import RAM_write_only_sequence_pkg::*;
    import RAM_read_only_sequence_pkg::*;
    import RAM_write_read_sequence_pkg::*;

    class RAM_test extends uvm_test;
        `uvm_component_utils(RAM_test)
        virtual RAM_interface ram_if;
        RAM_env ram_env;
        RAM_config ram_config;
        RAM_reset_sequence ram_reset_seq;
        RAM_write_only_sequence ram_write_only_seq;
        RAM_read_only_sequence ram_read_only_seq;
        RAM_write_read_sequence ram_write_read_seq;

        function new(string name = "RAM_test", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            ram_env = RAM_env::type_id::create("ram_env", this);
            ram_config = RAM_config::type_id::create("ram_config");
            ram_reset_seq = RAM_reset_sequence::type_id::create("ram_reset_seq");
            ram_write_only_seq = RAM_write_only_sequence::type_id::create("ram_write_only_seq");
            ram_read_only_seq = RAM_read_only_sequence::type_id::create("ram_read_only_seq");
            ram_write_read_seq = RAM_write_read_sequence::type_id::create("ram_write_read_seq");
            if(!uvm_config_db #(virtual RAM_interface)::get(this,"","RAM_IF",ram_config.ram_if))
                `uvm_fatal("build_phase","TEST - ERROR OCCURED")

            uvm_config_db#(RAM_config)::set(this, "*", "RAM_CFG", ram_config);
            ram_config.is_active = UVM_ACTIVE;
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            `uvm_info("run_phase", "reset sequence Starting", UVM_LOW)
            ram_reset_seq.start(ram_env.ram_agent.ram_sequencer);
            `uvm_info("run_phase", "reset sequence Completed", UVM_LOW)

            `uvm_info("run_phase", "write only sequence Starting", UVM_LOW)
            ram_write_only_seq.start(ram_env.ram_agent.ram_sequencer);
            `uvm_info("run_phase", "write only sequence Completed", UVM_LOW)

            `uvm_info("run_phase", "read only sequence Starting", UVM_LOW)
            ram_read_only_seq.start(ram_env.ram_agent.ram_sequencer);
            `uvm_info("run_phase", "read only sequence Completed", UVM_LOW)

            `uvm_info("run_phase", "write read sequence Starting", UVM_LOW)
            ram_write_read_seq.start(ram_env.ram_agent.ram_sequencer);
            `uvm_info("run_phase", "write read sequence Completed", UVM_LOW)

            `uvm_info("run_phase", "All sequences Completed", UVM_LOW)
            phase.drop_objection(this);
        endtask

    endclass: RAM_test
endpackage: RAM_test_pkg