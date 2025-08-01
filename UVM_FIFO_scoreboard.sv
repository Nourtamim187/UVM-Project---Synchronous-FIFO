package scoreboard_pkg;

    import sequence_item_pkg::*;     
    import uvm_pkg::*;                
    `include "uvm_macros.svh"       

    class fifo_scoreboard extends uvm_scoreboard;

        `uvm_component_utils(fifo_scoreboard)

        parameter WIDTH = 16;                     
        parameter DEPTH = 8;                  
        static int error_count = 0;                
        static int correct_count = 0;              
        logic [WIDTH-1:0] data_out_ref;             
        parameter max_fifo_addr_ref = $clog2(DEPTH); 
        uvm_analysis_export #(fifo_sequence_item) sc_export; 
        uvm_tlm_analysis_fifo #(fifo_sequence_item) fifo_sc; 
        fifo_sequence_item item;                   
        logic [WIDTH-1:0] fifo_ref [DEPTH-1:0];     
        bit [max_fifo_addr_ref:0] fifo_count_ref;   
        bit [max_fifo_addr_ref-1:0] write_pointer_ref; 
        bit [max_fifo_addr_ref-1:0] read_pointer_ref;  

        function new(string name = "fifo_scoreboard", uvm_component parent = null);
            super.new(name, parent);  
            write_pointer_ref = 0; 
            read_pointer_ref = 0;
            fifo_count_ref = 0;
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            sc_export = new("sc_export", this); 
            fifo_sc = new("fifo_sc", this);     
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            sc_export.connect(fifo_sc.analysis_export); 
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                fifo_sc.get(item);               
                ref_model(item);                   
                
                if (item.data_out != data_out_ref) begin
                    `uvm_error("run_phase", $sformatf("error encountered expected out = 0b%b , design stimulus and output : %s", data_out_ref, item.convert2string()))
                    error_count++;                 
                end
                else begin
                    `uvm_info("run_phase", $sformatf("correct output : %s", item.convert2string()), UVM_HIGH)
                    correct_count++;                
                end
            end
        endtask

        function void report_phase(uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("report_phase", $sformatf("correct cases : %d", correct_count), UVM_MEDIUM)
            `uvm_info("report_phase", $sformatf("error cases : %d", error_count), UVM_MEDIUM)
        endfunction

        function void ref_model(fifo_sequence_item item);
            if (!item.rst_n) begin
                
                write_pointer_ref <= 0; 
                read_pointer_ref <= 0;
                fifo_count_ref <= 0;
            end
            else begin
               
                fork
                    begin
                     
                        if (item.wr_en && !item.full) begin
                            fifo_ref[write_pointer_ref] <= item.data_in; 
                            write_pointer_ref <= write_pointer_ref + 1; 
                        end
                    end
                    begin
                       
                        if (item.rd_en && !item.empty) begin
                            data_out_ref <= fifo_ref[read_pointer_ref]; 
                            read_pointer_ref <= read_pointer_ref + 1; 
                        end
                    end
                    begin
                       
                        if (({item.wr_en, item.rd_en} == 2'b10 && !item.full) || 
                            ({item.wr_en, item.rd_en} == 2'b11 && item.empty)) 
                            fifo_count_ref <= fifo_count_ref + 1; 
                        else if (({item.wr_en, item.rd_en} == 2'b01 && !item.empty) || 
                                 ({item.wr_en, item.rd_en} == 2'b11 && item.full))
                            fifo_count_ref <= fifo_count_ref - 1; 
                    end
                join
            end
        endfunction
    endclass 

endpackage 
