module top_module (
    input clk,
    input areset,
    input x,
    output reg z
); 
    parameter [1:0]A=2'b00,B=2'b01,C=2'b10;
    reg [1:0]present,next;
    
    always @(*)begin
        case(present)
            A:next=(x)? B:A;
            B:next=(x)? C:B;
            C:next=(x)?C:B;
        endcase
    end
    
    always @(posedge clk or posedge areset)begin
        if(areset)present<=A;
        else present<=next;
    end
    
    assign z=present==B;
            

endmodule
