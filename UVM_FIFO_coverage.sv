
package coverage_pkg;

    
    import sequence_item_pkg::*;   
    import uvm_pkg::*;             
    `include "uvm_macros.svh"     

    class fifo_coverage extends uvm_component;

        `uvm_component_utils(fifo_coverage)

        uvm_analysis_export #(fifo_sequence_item) cov_export;

        uvm_tlm_analysis_fifo #(fifo_sequence_item) fifo_cov;

        fifo_sequence_item cov_item;
        
        covergroup cvr_gb;

            cp_rd_en:       coverpoint cov_item.rd_en;
            cp_wr_en:       coverpoint cov_item.wr_en;
            cp_wr_ack:      coverpoint cov_item.wr_ack;
            cp_overflow:    coverpoint cov_item.overflow;
            cp_full:        coverpoint cov_item.full;
            cp_empty:       coverpoint cov_item.empty;
            cp_almostfull:  coverpoint cov_item.almostfull;
            cp_almostempty: coverpoint cov_item.almostempty;
            cp_underflow:   coverpoint cov_item.underflow;

            cross cp_rd_en, cp_wr_en, cp_wr_ack;
            cross cp_rd_en, cp_wr_en, cp_overflow;
            cross cp_rd_en, cp_wr_en, cp_full;
            cross cp_rd_en, cp_wr_en, cp_empty;
            cross cp_rd_en, cp_wr_en, cp_almostfull;
            cross cp_rd_en, cp_wr_en, cp_almostempty;
            cross cp_rd_en, cp_wr_en, cp_underflow;

        endgroup  

        function new(string name = "fifo_coverage",uvm_component parent = null);
            super.new(name, parent);  
            cvr_gb = new();           
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            cov_export = new("cov_export", this);   
            fifo_cov = new("fifo_cov", this);      
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            cov_export.connect(fifo_cov.analysis_export);  
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                fifo_cov.get(cov_item);   
                cvr_gb.sample();          
            end
        endtask

    endclass  

endpackage  
