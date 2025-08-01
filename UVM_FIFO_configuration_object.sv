package configuration_object_pkg;

    import uvm_pkg::*;           
    `include "uvm_macros.svh"    

    class fifo_configuration_object extends uvm_object;

        `uvm_object_utils(fifo_configuration_object)

        virtual FIFO_INT fifo_vif;

        function new(string name = "fifo_configuration_object");
            super.new(name);  
        endfunction

    endclass 

endpackage 
