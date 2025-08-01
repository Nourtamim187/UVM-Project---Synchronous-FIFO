package agent_pkg;
    import configuration_object_pkg::*;  
    import driver_pkg::*;                    
	import monitor_pkg::*;               
    import sequence_item_pkg::*;         
    import reset_sequence_pkg::*;        
    import read_only_sequence_pkg::*;    
    import write_only_sequence_pkg::*;  
    import read_write_sequence_pkg::*;   
    import sequencer_pkg::*;             
    import uvm_pkg::*;                  
    `include "uvm_macros.svh"            

  
    class fifo_agent extends uvm_agent;
        `uvm_component_utils(fifo_agent); 

        fifo_driver drv;                        
        fifo_sequencer sqr;                    
        fifo_monitor mtr;                       
        fifo_configuration_object obj;          
        uvm_analysis_port #(fifo_sequence_item) agent_conn; 

        function new(string name = "fifo_agent", uvm_component parent = null);
            super.new(name, parent);  
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);  
            if(!uvm_config_db#(fifo_configuration_object)::get(this,"","FIFO_CONFIG_OBJ",obj)) begin
                `uvm_fatal("build phase","Unable to get the configuration object");  
            end
            drv = fifo_driver::type_id::create("drv", this);
            sqr = fifo_sequencer::type_id::create("sqr", this);
            mtr = fifo_monitor::type_id::create("mtr", this);
            agent_conn = new("agent_conn", this);
        endfunction
        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);  
            drv.fifo_vif = obj.fifo_vif;
            mtr.fifo_vif = obj.fifo_vif;
            drv.seq_item_port.connect(sqr.seq_item_export);
            mtr.mon_ap.connect(agent_conn);
        endfunction
    endclass
endpackage
