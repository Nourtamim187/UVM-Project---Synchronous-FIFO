package environment_pkg;

    import sequence_item_pkg::*;      
    import reset_sequence_pkg::*;     
    import read_only_sequence_pkg::*;
    import write_only_sequence_pkg::*; 
    import read_write_sequence_pkg::*; 
    import sequencer_pkg::*;        
    import agent_pkg::*;              
    import coverage_pkg::*;           
    import scoreboard_pkg::*;        
    import uvm_pkg::*;                
    `include "uvm_macros.svh"       

    class fifo_environment extends uvm_env;

        `uvm_component_utils(fifo_environment)

        fifo_agent fifo_agent_env;     
        fifo_scoreboard fifo_sc;         
        fifo_coverage fifo_cvr;         

        function new(string name = "fifo_environment", uvm_component parent = null);
            super.new(name, parent); 
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            fifo_agent_env = fifo_agent::type_id::create("fifo_agent_env", this);
            fifo_sc = fifo_scoreboard::type_id::create("fifo_sc", this);
            fifo_cvr = fifo_coverage::type_id::create("fifo_cvr", this); 
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            fifo_agent_env.agent_conn.connect(fifo_sc.sc_export);
            fifo_agent_env.agent_conn.connect(fifo_cvr.cov_export);
        endfunction

    endclass 

endpackage 
