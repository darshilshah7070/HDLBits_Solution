module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
    wire [31:0]b_=b^({32{sub}});
    wire cout;
    add16 hehe1(a[15:0],b_[15:0],sub,sum[15:0],cout);
    add16 hehe2(a[31:16],b_[31:16],cout,sum[31:16],);

endmodule
