module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );
    
    genvar i;
    fa(a[0],b[0],cin,cout[0],sum[0]);
    
    generate 
        for (i=1;i<100;i=i+1)begin: hehe
            fa(a[i],b[i],cout[i-1],cout[i],sum[i]);
        end
            
    endgenerate

endmodule

module fa(input a,b,cin,output cout,sum);
    assign {cout,sum}=a+b+cin;
endmodule
