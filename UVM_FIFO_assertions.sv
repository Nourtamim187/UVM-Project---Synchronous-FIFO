module SVA (FIFO_INT.DUT fifo_interface_instance); // Bind the interface instance to the assertions

    //`ifdef SIM 
    property write_acknowledge;
        @(posedge fifo_interface_instance.clk) disable iff(!fifo_interface_instance.rst_n) 
            (fifo_interface_instance.wr_en && !fifo_interface_instance.full) |=> fifo_interface_instance.wr_ack;
    endproperty
    property full_flag;
        @(posedge fifo_interface_instance.clk) 
            (DUT.count == fifo_interface_instance.FIFO_DEPTH) |-> fifo_interface_instance.full == 1;
    endproperty
    property empty_flag;
        @(posedge fifo_interface_instance.clk) 
            (DUT.count == 0) |-> fifo_interface_instance.empty == 1;
    endproperty

    property almostfull_flag;
        @(posedge fifo_interface_instance.clk) 
            (DUT.count == fifo_interface_instance.FIFO_DEPTH-1) |-> fifo_interface_instance.almostfull;
    endproperty

    property almostempty_flag;
        @(posedge fifo_interface_instance.clk) 
            (DUT.count == 1) |-> fifo_interface_instance.almostempty;
    endproperty

    property overflow_flag;
        @(posedge fifo_interface_instance.clk) disable iff(!fifo_interface_instance.rst_n) 
            (fifo_interface_instance.full && fifo_interface_instance.wr_en) |=> fifo_interface_instance.overflow;
    endproperty

    property underflow_flag;
        @(posedge fifo_interface_instance.clk) disable iff(!fifo_interface_instance.rst_n) 
            (fifo_interface_instance.empty && fifo_interface_instance.rd_en) |=> fifo_interface_instance.underflow;
    endproperty

    property counter_operation_up;
        @(posedge fifo_interface_instance.clk) disable iff(!fifo_interface_instance.rst_n) 
            ((({fifo_interface_instance.wr_en, fifo_interface_instance.rd_en} == 2'b10) && (!fifo_interface_instance.full)) || 
            (({fifo_interface_instance.wr_en, fifo_interface_instance.rd_en} == 2'b11) && (fifo_interface_instance.empty))) 
            |=> DUT.count == $past(DUT.count) + 1;
    endproperty

    property counter_operation_down;
        @(posedge fifo_interface_instance.clk) disable iff(!fifo_interface_instance.rst_n) 
            ((({fifo_interface_instance.wr_en, fifo_interface_instance.rd_en} == 2'b01) && (!fifo_interface_instance.empty)) || 
            (({fifo_interface_instance.wr_en, fifo_interface_instance.rd_en} == 2'b11) && (fifo_interface_instance.full))) 
            |=> DUT.count == $past(DUT.count) - 1;
    endproperty

    property read_pointer_operation;
        @(posedge fifo_interface_instance.clk) disable iff(!fifo_interface_instance.rst_n || fifo_interface_instance.empty ||!fifo_interface_instance.rd_en ||!DUT.rd_ptr) 
            (fifo_interface_instance.rd_en && !fifo_interface_instance.empty) |=> DUT.rd_ptr == $past(DUT.rd_ptr) + 1;
    endproperty

    property write_pointer_operation;
        @(posedge fifo_interface_instance.clk) disable iff(!fifo_interface_instance.rst_n|| !fifo_interface_instance.wr_en || fifo_interface_instance.full ||!DUT.wr_ptr) 
            (fifo_interface_instance.wr_en && !fifo_interface_instance.full) |=> (DUT.wr_ptr == $past(DUT.wr_ptr) + 1);
    endproperty

    always_comb begin
        if(!fifo_interface_instance.rst_n) begin
            a_reset: assert final(DUT.count == 0); 
            b_reset: assert final(fifo_interface_instance.overflow == 0); 
            c_reset: assert final(fifo_interface_instance.underflow == 0); 
            d_reset: assert final(DUT.wr_ptr == 0); 
            e_reset: assert final(DUT.rd_ptr == 0); 
            f_reset: assert final(fifo_interface_instance.wr_ack == 0); 
        end
    end

    ast1  : assert property(write_acknowledge);      
	//else $fatal("Assertion failed: 'wr_ack' should be asserted when write occurs and FIFO is not full!");
    cvr1  : cover property(write_acknowledge);
    ast2  : assert property(full_flag) ;            
	//else $fatal("Assertion failed: 'full' flag mismatch with fifo_count!");
    cvr2  : cover property(full_flag);
    ast3  : assert property(empty_flag)	;          
	//else $fatal("Assertion failed: 'empty' flag mismatch with fifo_count!");
    cvr3  : cover property(empty_flag);
    ast4  : assert property(almostfull_flag);         
	//else $fatal("Assertion failed: 'almostfull' flag mismatch with fifo_count!");
    cvr4  : cover property(almostfull_flag);
    ast5  : assert property(almostempty_flag);         
	//else $fatal("Assertion failed: 'almostempty' flag mismatch with fifo_count!");
    cvr5  : cover property(almostempty_flag);
    ast6  : assert property(overflow_flag)  ;         
	//else $fatal("Assertion failed: 'overflow' flag mismatch if full and wr_en it should be asserted!");
    cvr6  : cover property(overflow_flag);
    ast7  : assert property(underflow_flag);           
	//else $fatal("Assertion failed: 'underflow' flag mismatch if empty and rd_en it should be asserted!");
    cvr7  : cover property(underflow_flag);
    ast8  : assert property(counter_operation_up) ;    
	//else $fatal("Assertion failed: 'count' when wr_en is high and rd_en is low it should increase!");
    cvr8  : cover property(counter_operation_up);
    ast9  : assert property(counter_operation_down)  ; 
	//else $fatal("Assertion failed: 'count' when wr_en is low and rd_en is high it should decrease!");
    cvr9  : cover property(counter_operation_down);
    ast10 : assert property(read_pointer_operation) ;  
	//else $fatal("Assertion failed: 'rd_ptr' pointer mismatch when read occurs it should increase!");
    cvr10 : cover property(read_pointer_operation);
    ast11 : assert property(write_pointer_operation) ; 
	//else $fatal("Assertion failed: 'wr_ptr' pointer mismatch when write occurs it should increase!");
    cvr11 : cover property(write_pointer_operation);

    //`endif 

endmodule
