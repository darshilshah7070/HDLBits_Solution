module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );
    wire [99:0]cout_;
        genvar i;
    bcd_fadd hehe(a[3:0],b[3:0],cin,cout_[0],sum[3:0]);
        

    
    generate 
        for(i=4;i<400;i=i+4)begin: hehe2
            bcd_fadd okok(a[i+3:i],b[i+3 : i],cout_[i/4 - 1],cout_[i/4],sum[i+3 : i]);
        end
    endgenerate
            assign cout=cout_[99];

endmodule
