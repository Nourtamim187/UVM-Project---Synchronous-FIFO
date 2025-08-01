package monitor_pkg;

    import sequence_item_pkg::*;    
    import uvm_pkg::*;               
    `include "uvm_macros.svh"       

    class fifo_monitor extends uvm_monitor;

        `uvm_component_utils(fifo_monitor)

        virtual FIFO_INT fifo_vif;  
        fifo_sequence_item fifo_seq_item;  
        uvm_analysis_port #(fifo_sequence_item) mon_ap;

        function new(string name = "fifo_monitor", uvm_component parent = null);
            super.new(name, parent); 
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            mon_ap = new("mon_ap", this); 
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                
                fifo_seq_item = fifo_sequence_item::type_id::create("fifo_seq_item");
                
               
                @(negedge fifo_vif.clk);

               
                fifo_seq_item.rst_n       = fifo_vif.rst_n;
                fifo_seq_item.data_in     = fifo_vif.data_in;
                fifo_seq_item.wr_en       = fifo_vif.wr_en;
                fifo_seq_item.rd_en       = fifo_vif.rd_en;
                fifo_seq_item.data_out    = fifo_vif.data_out;
                fifo_seq_item.wr_ack      = fifo_vif.wr_ack;
                fifo_seq_item.full        = fifo_vif.full;
                fifo_seq_item.empty       = fifo_vif.empty;
                fifo_seq_item.almostfull  = fifo_vif.almostfull;
                fifo_seq_item.almostempty = fifo_vif.almostempty;
                fifo_seq_item.overflow    = fifo_vif.overflow;
                fifo_seq_item.underflow   = fifo_vif.underflow;

              
                mon_ap.write(fifo_seq_item);

                
                `uvm_info("run_phase", fifo_seq_item.convert2string(), UVM_HIGH);
            end
        endtask
    endclass 

endpackage 
