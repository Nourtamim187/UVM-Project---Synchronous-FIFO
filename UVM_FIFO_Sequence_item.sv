package sequence_item_pkg;

    import uvm_pkg::*;                
    `include "uvm_macros.svh"       

    class fifo_sequence_item extends uvm_sequence_item;

        `uvm_object_utils(fifo_sequence_item)

        parameter WIDTH_F = 16;         
        parameter DEPTH_F = 8;          
        parameter RD_EN_ON_DIST = 30;   
        parameter WR_EN_ON_DIST = 70;  

        rand logic [WIDTH_F-1:0] data_in;   
        rand logic rst_n, wr_en, rd_en;      
        logic [WIDTH_F-1:0] data_out;        
        logic wr_ack, overflow;              
        logic full, empty, almostfull, almostempty, underflow; 

        function new(string name = "fifo_sequence_item");
            super.new(name);  
        endfunction

        function string convert2string();
            return $sformatf("%s rst_n = 0b%b , data_in = 0b%b , wr_en = 0b%b , rd_en = 0b%b , data_out = 0b%b , wr_ack = 0b%b , overflow = 0b%b, 
            underflow = 0b%b , full = 0b%b , empty = 0b%b , almostfull = 0b%b , almostempty = 0b%b",
            super.convert2string(),
            rst_n, data_in, wr_en, rd_en, data_out, wr_ack, overflow, underflow, full, empty, almostfull, almostempty);
        endfunction
        function string convert2string_stimulus();
            return $sformatf("rst_n = 0b%b , data_in = 0b%b , wr_en = 0b%b , rd_en = 0b%b", rst_n, data_in, wr_en, rd_en);
        endfunction
        constraint reset_n {
            rst_n dist {
                0 := 20, 
                1 := 80   
            };
        }

        constraint write_enable {
            wr_en dist {
                0 := 100 - WR_EN_ON_DIST,  
                1 := WR_EN_ON_DIST         
            };
        }

        constraint read_enable {
            rd_en dist {
                0 := 100 - RD_EN_ON_DIST,  
                1 := RD_EN_ON_DIST         
            };
        }
    endclass 

endpackage  
