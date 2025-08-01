
package driver_pkg;

    import configuration_object_pkg::*; 
    import sequence_item_pkg::*;        
    import uvm_pkg::*;                  
    `include "uvm_macros.svh"         

    class fifo_driver extends uvm_driver #(fifo_sequence_item);

        `uvm_component_utils(fifo_driver);

        virtual FIFO_INT fifo_vif;           
        fifo_sequence_item fifo_seq_item;   

        function new(string name = "fifo_driver", uvm_component parent = null);
            super.new(name, parent); 
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase); 
            forever begin
                fifo_seq_item = fifo_sequence_item::type_id::create("fifo_seq_item"); 
                seq_item_port.get_next_item(fifo_seq_item); 
                @(negedge fifo_vif.clk); 
                
                
                fifo_vif.rst_n   = fifo_seq_item.rst_n;   
                fifo_vif.wr_en   = fifo_seq_item.wr_en;   
                fifo_vif.rd_en   = fifo_seq_item.rd_en;   
                fifo_vif.data_in = fifo_seq_item.data_in; 
                
                seq_item_port.item_done(); 
                `uvm_info("run_phase", fifo_seq_item.convert2string_stimulus(), UVM_HIGH) 
            end
        endtask
    endclass 

endpackage 
