package test_pkg;

    import configuration_object_pkg::*;  
    import environment_pkg::*;          
    import reset_sequence_pkg::*;       
    import write_only_sequence_pkg::*;   
    import read_only_sequence_pkg::*;    
    import read_write_sequence_pkg::*;   
    import uvm_pkg::*;                  
    `include "uvm_macros.svh"            

    class fifo_test extends uvm_test;

        `uvm_component_utils(fifo_test)

        fifo_configuration_object fifo_config_obj_test;  
        fifo_environment env;                            
        virtual FIFO_INT fifo_vif;                       
        fifo_reset_sequence reset_seq;                   
        fifo_write_only_sequence write_seq;              
        fifo_read_only_sequence read_seq;                
        fifo_read_write_sequence read_write_seq;         

        function new(string name = "fifo_test", uvm_component parent = null);
            super.new(name, parent);  
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            
            env = fifo_environment::type_id::create("env", this);
            fifo_config_obj_test = fifo_configuration_object::type_id::create("fifo_config_obj_test");
            reset_seq = fifo_reset_sequence::type_id::create("reset_seq");
            write_seq = fifo_write_only_sequence::type_id::create("write_seq");
            read_seq = fifo_read_only_sequence::type_id::create("read_seq");
            read_write_seq = fifo_read_write_sequence::type_id::create("read_write_seq");

            
            if (!uvm_config_db#(virtual FIFO_INT)::get(this, "", "FIFO_INTERFACE", fifo_config_obj_test.fifo_vif))
                `uvm_fatal("build phase", "Unable to get the virtual interface");

            
            uvm_config_db#(fifo_configuration_object)::set(null, "*", "FIFO_CONFIG_OBJ", fifo_config_obj_test);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);  

            
            `uvm_info("run phase", "Reset asserted", UVM_LOW)
            reset_seq.start(env.fifo_agent_env.sqr);
            `uvm_info("run phase", "Reset deasserted", UVM_LOW)

            
            `uvm_info("run phase", "Write sequence asserted", UVM_LOW)
            write_seq.start(env.fifo_agent_env.sqr);
            `uvm_info("run phase", "Write sequence deasserted", UVM_LOW)

           
            `uvm_info("run phase", "Read sequence asserted", UVM_LOW)
            read_seq.start(env.fifo_agent_env.sqr);
            `uvm_info("run phase", "Read sequence deasserted", UVM_LOW)

            
            `uvm_info("run phase", "Read-write sequence asserted", UVM_LOW)
            read_write_seq.start(env.fifo_agent_env.sqr);
            `uvm_info("run phase", "Read-write sequence deasserted", UVM_LOW)

            phase.drop_objection(this);  
        endtask

    endclass  

endpackage  
