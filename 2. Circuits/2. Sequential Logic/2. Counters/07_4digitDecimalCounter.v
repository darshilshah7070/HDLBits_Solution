module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    output [3:1] ena,
    output [15:0] q);
    wire [3:0]q1,q2,q3,q4;
    bcd unit(clk,reset,1,q4);
    assign ena[1]=(q4==4'd9);
    assign ena[2]=(q3==4'd9 & q4==4'd9);
    assign ena[3]=(q2==4'd9 & q3==4'd9 & q4==4'd9);
    bcd tenth(clk,reset,ena[1],q3);
    bcd thousand(clk,reset,ena[2],q2);
    bcd ten_thousand(clk,reset,ena[3],q1);
    assign q={q1,q2,q3,q4};
    

endmodule

module bcd(input clk,reset,en,output [3:0]count);
    always @(posedge clk)begin
        if(reset) count<=0; // you have to think reset is higer priority than en remember it!!
        else begin
            if(en)begin
                if(count ==4'd9)count<=0;
        		else count<=count+1;
            end
        end
    end
endmodule
