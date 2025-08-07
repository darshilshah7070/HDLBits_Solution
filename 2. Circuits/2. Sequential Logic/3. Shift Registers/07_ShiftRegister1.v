module top_module (
    input clk,
    input resetn,   // synchronous reset
    input in,
    output out);
    reg [3:0]hehe;
    always @(posedge clk)begin
        if(!resetn)hehe<=0;
        else hehe<={in,hehe[3:1]};
    end
    assign out=hehe[0];
endmodule
