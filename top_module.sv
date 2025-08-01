import test_pkg::*;
import environment_pkg::*;
import uvm_pkg::*;
`include "uvm_macros.svh";



module top_module;

        bit clk; 
        initial begin
            clk = 0;               
            forever #1 clk = ~clk;  
        end
    
        FIFO_INT fifo_interface_instance (clk);  
        FIFO DUT (fifo_interface_instance);      

        bind FIFO SVA FIFO_SVA (fifo_interface_instance);
    

        initial begin
           
            uvm_config_db#(virtual FIFO_INT)::set(null, "uvm_test_top", "FIFO_INTERFACE", fifo_interface_instance);
            run_test("fifo_test");
        end
    
    endmodule
    