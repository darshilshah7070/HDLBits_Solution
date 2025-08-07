module top_module(
    input clk,
    input areset,    // Asynchronous reset to state B
    input in,
    output out);//  

    parameter A=0, B=1; 
    reg state, next_state;

    // Why next state updation in combinational block and current state updation in a sequential block ??
    	// next_state is a imaginary state that will change when the input changes, it tells like what the current state
		// wiil change to at the edge of the clock thats why it is in a combinational block 
    	// current_state is a real state it will update to the next state at the edge of the clock that why it is in a 
    	//sequential block
    
    always @(*) begin    // This is a combinational always block
        case(state)
            A : next_state = (in==1) ? A : B;
            B : next_state = (in==1) ? B : A;
        endcase
    end

    always @(posedge clk, posedge areset) begin    // This is a sequential always block
        if(areset)state<=B;
        else state<=next_state;
    end

   
     assign out = state==B;

endmodule
