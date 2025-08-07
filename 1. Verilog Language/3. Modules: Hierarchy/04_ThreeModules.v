module top_module ( input clk, input d, output q );
    wire q1,q2;
    my_dff a(clk,d,q1);
    my_dff b(clk,q1,q2);
    my_dff c(clk,q2,q);
endmodule
