module top_module (
    input clk,
    input aresetn,    // Asynchronous active-low reset
    input x,
    output z ); 
    
    parameter [1:0]s0=0,s1=1,s2=2;
    
    reg[1:0]ps,ns;
    always @(*)begin
        case(ps)
            s0:begin
                ns=x ? s1:s0;
                z=0;
            end
            s1:begin
                ns=x ? s1:s2;
                z=0;
            end
            s2:begin
                if(x)begin
                    ns=s1;
                    z=1;
                end
                else begin
                    ns=s0;
                    z=0;
                end
            end
        endcase
    end
    
    always @(posedge clk,negedge aresetn)begin
        if(!aresetn)ps<=s0;
        else ps<=ns;
    end

endmodule
