module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    output walk_left,
    output walk_right,
    output aaah ); 
    
    parameter LEFT=0,RIGHT=1,GND_L=2,GND_R=3;
    reg [1:0]state,next_state;
    
    //next_state logic
    always @(*)begin
        case(state)
            LEFT : begin 
                if(!ground) next_state=GND_L;
                else begin
                if (bump_left) next_state=RIGHT;
                else next_state=LEFT;
                end
            end
            RIGHT : begin
                if(!ground) next_state=GND_R;
                else begin
                if (bump_right) next_state=LEFT;
                else next_state=RIGHT;
                end
            end
            GND_L : next_state=(ground) ? LEFT : GND_L;
            GND_R : next_state=(ground) ? RIGHT : GND_R;
        endcase
    end
    
    //state logic
    always @(posedge clk or posedge areset)
        begin
            if(areset)state<=LEFT;
            else state<=next_state;
        end
    
    //output logic
    assign walk_left=state==LEFT;
    assign walk_right=state==RIGHT;
    assign aaah=(state==GND_L) || (state==GND_R);

endmodule
