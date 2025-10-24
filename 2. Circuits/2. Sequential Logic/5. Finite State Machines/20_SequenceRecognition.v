module top_module(
    input clk,
    input reset,    // Synchronous reset
    input in,
    output disc,
    output flag,
    output err);
    
    parameter [3:0]s0=0,s1=1,s2=2,s3=3,s4=4,s5=5,s6=6,s7=7,s8=8,s9=9,s10=10;
    
    reg[3:0]ps,ns;
    
    //combo
    always @(*)begin
        case(ps)
            s0:ns=(in)?s0:s1;
            s1:ns=(in)?s2:s1;
            s2:ns=(in)?s3:s1;
            s3:ns=(in)?s4:s1;
            s4:ns=(in)?s5:s1;
            s5:ns=(in)?s6:s1;
            s6:ns=(in)?s8:s7;
            s7:ns=(in)?s2:s1;
            s8:ns=(in)?s10:s9;
            s9:ns=(in)?s2:s1;
            s10:ns=(in)?s10:s1;
        endcase
    end
    
    //sec
    always @(posedge clk)begin
        if(reset)ps<=s1;
        else ps<=ns;
    end
    
    //output
    always @(*)begin
        disc=ps==s7;
        flag=ps==s9;
        err=ps==s10;
    end

endmodule
