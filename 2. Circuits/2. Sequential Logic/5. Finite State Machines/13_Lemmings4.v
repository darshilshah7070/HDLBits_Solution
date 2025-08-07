module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging ); 
    
    //it require seven states
    parameter LEFT=0,RIGHT=1,GND_L=2,GND_R=3,DIG_L=4,DIG_R=5,OVER=6;
    reg [2:0]state,next_state;
    reg [6:0]count; //here 7 bit counter for saftey because there is no limit of input 
    
    //state logic
    always @(posedge clk or posedge areset)begin
        if(areset)state<=LEFT;	
        else if (state==GND_L || state==GND_R)begin
            state<=next_state;
            count<=count+1;
        end
        else begin
            state<=next_state;
            count<=0;
        end
    end
    
    //next_state logic
    always @(*)begin
        case(state)
            LEFT : next_state=(!ground) ? GND_L : (dig ? DIG_L : (bump_left ? RIGHT:LEFT) );
            RIGHT : next_state=(!ground) ? GND_R : (dig ? DIG_R : (bump_right ? LEFT: RIGHT) );
            DIG_L : next_state=(ground) ? DIG_L : GND_L;
            DIG_R : next_state=(ground) ? DIG_R : GND_R;
            GND_L : next_state=(ground) ? (count > 19 ? OVER : LEFT): GND_L;
            GND_R : next_state=(ground) ? (count > 19 ? OVER : RIGHT) : GND_R;
            OVER : next_state=OVER;
        endcase
    end
    
    //output logic
    assign walk_left= state==LEFT;
    assign walk_right= state==RIGHT;
    assign digging = state==DIG_L || state==DIG_R;
    assign aaah = state==GND_L || state==GND_R;

endmodule
