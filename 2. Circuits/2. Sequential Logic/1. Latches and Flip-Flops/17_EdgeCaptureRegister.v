module top_module (
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);
    reg [31:0]inter;
    always @(posedge clk)begin
        inter<= ~in;
        if(reset) out<=0;
        else begin
            
            out<=out | (~(in | inter)); //second half is the 1->0 detecter you know;
            
        end
        
    end

endmodule
