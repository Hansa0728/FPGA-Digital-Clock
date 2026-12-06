module DigitalCLock(
input clk,
input sw, //switch[0] to enable the clock
input btnC,  //reset button
input btnU, // hour increment
input btnR,  // min increment
output [6:0] HEX0,
output [6:0] HEX1,
output [6:0] HEX2,
output [6:0] HEX3,
output [6:0] HEX4,
output [6:0] HEX5 );

wire [3:0] s1,s2,m1,m2,h1,h2;  
reg hrup = 0,minup = 0;  //digital_clock module

wire btnCclr,btnUclr,btnRclr;  //Debouncing Module  here btnCclr - reset, btnUclr - hrup , btnRclr - min up 
reg btnCclr_prev = 0,btnUclr_prev = 0,btnRclr_prev = 0; //to store button clear  logic

//instantiate the debouncing module 
 
Debouncing dbC(btnC,clk,btnCclr);
Debouncing dbU(btnU,clk,btnUclr);
Debouncing dbR(btnR,clk,btnRclr);


Decoder disp0(s1, HEX0);   // Seconds ones
Decoder disp1(s2, HEX1);   // Seconds tens
Decoder disp2(m1, HEX2);   // Minutes ones
Decoder disp3(m2, HEX3);   // Minutes tens
Decoder disp4(h1, HEX4);   // Hours ones
Decoder disp5(h2, HEX5);   // Hours tens*/

//instantiate the digital_clock module
digital_clock  clock(clk,sw,btnCclr,hrup,minup,s1,s2,m1,m2,h1,h2);

//setting up the logic for the clock , hrup, and minup using the pushbuttons
always @(posedge clk)
begin
if(btnCclr)
begin
    btnUclr_prev <= 0;
    btnRclr_prev <= 0;
    hrup <= 0;
    minup <= 0;
end
else
begin
btnUclr_prev<= btnUclr;
btnRclr_prev<= btnRclr;

if (btnUclr_prev ==1'b0 && btnUclr == 1'b1)  hrup<=1'b1; else hrup <= 1'b0;
// hrup button is zero and clr button is high then hrup is pressed , active
if (btnRclr_prev ==1'b0 && btnRclr == 1'b1)  minup<= 1'b1 ; else minup <= 1'b0;
// minup button is zero and clr button is high then minup is pressed , active
end
end
endmodule

//Decoder

module Decoder(input [3:0]in, output reg [6:0]seg);  //6 bits as input and display them as output by &-segment 
always@ (*)
begin
case(in)
0: seg=7'b1000000;
1: seg=7'b1111001;
2: seg=7'b0100100;
3: seg=7'b0110000;
4: seg=7'b0011001;
5: seg=7'b0010010;
6: seg=7'b0000010;
7: seg=7'b1111000;
8: seg=7'b0000000;
9: seg=7'b0010000;
default: seg=7'b1111111;
endcase
end
endmodule
 
//digitalClock

module digital_clock(
input clk,
input en,
input rst,  //all of these are for input and output
input hrup,
input minup,
output [3:0] s1,
output [3:0] s2,
output [3:0] m1,
output [3:0] m2,
output [3:0] h1,
output [3:0] h2
);
//time display  h2 h1: m2 m1: s2 s1
reg [5:0] hour = 6'd0, min = 6'd0, sec = 6'd0;  //we required 60 sec and 60 min to changes values of min and hour respectively , now for that representation we required 6 bits as 2^6 is 64
reg [25:0] clkc=0;
localparam [25:0]onesec= 50_000_000; //1 second

always @(posedge clk)
begin
    if (rst)
    begin
        hour <= 0;
        min  <= 0;
        sec  <= 0;
        clkc <= 0;
    end

    // Minute adjustment
   else if (minup)
begin
    sec <= 0;

    if(min == 6'd59)
    begin
        min <= 0;

        if(hour == 6'd23)
            hour <= 0;
        else
            hour <= hour + 1'b1;
    end
    else
        min <= min + 1'b1;
end

    // Hour adjustment
   else if (hrup)
begin
    sec <= 0;

    if(hour == 6'd23)
        hour <= 0;
    else
        hour <= hour + 1'b1;
end

    // Normal clock running
    else if (en)
    begin
        if (clkc == onesec)
        begin
            clkc <= 0;

            if (sec == 6'd59)
            begin
                sec <= 0;

                if (min == 6'd59)
                begin
                    min <= 0;

                    if (hour == 6'd23)
                        hour <= 0;
                    else
                        hour <= hour + 1'b1;
                end
                else
                    min <= min + 1'b1;
            end
            else
                sec <= sec + 1'b1;
        end
        else
            clkc <= clkc + 26'd1;
    end

    // Pause the clock when enable is OFF
    else
    begin
        clkc <= 0;
    end
end

assign s1 = sec % 10;
assign s2 = sec / 10;

assign m1 = min % 10;
assign m2 = min / 10;

assign h1 = hour % 10;
assign h2 = hour / 10;

endmodule

//Clock divider for debouncing
module Slow_clock(
input clk_in,  // input clock of the board
output reg clk_out = 1'b0  // 4Hz slow clock 
);

reg [22:0] count = 23'd0;  // 2^23 is equals to the 6250000

always@ (posedge clk_in)
begin
count<=count + 23'd1;
if(count==6250000)
begin
count<= 0;
clk_out <= ~clk_out;
end
end
endmodule
//D- flip flop

module D_FF(
input clk,
input D,
output reg Q = 1'b0,
output reg Qbar = 1'b0);
always @(posedge clk)
begin
Q<=D;
Qbar<=~D;
end
endmodule

// Debouncing Module for push button

module Debouncing (
input pb , // Push button
input clk_in,
output led
);
wire clk_out, Q1,Q2,Q2_bar,Q1_bar;
Slow_clock u1(clk_in,clk_out);
D_FF d1(clk_out,pb,Q1,Q1_bar);
D_FF d2(clk_out,Q1,Q2,Q2_bar);

assign led= Q1 & Q2_bar; 
endmodule 
 