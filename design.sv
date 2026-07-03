module buggy(
  //changes clk1 to clk0
  input  clk0, clk2, rst,
  //added new line in main
  input sum,
  input  [3:0] a, b,
  output reg [3:0] y);
  wire net;          //2 floating
  wire tmp;
  assign tmp=a[0]&b[0]; //3 implicit
  wire p,q;          //4 comb loop
  assign p = q & a[1];
  assign q = p | b[1];
  reg d1;            //5 CDC
  always@(posedge clk1) d1<=a[2];
  always@(posedge clk2) y[0]<=d1;

  always@(*)            //6 dead
    if(1'b0) y[1]=net;
  always@(posedge clk1) //7 block
    y[2] = a[3]+b[3];
  always@(a)         // sens list
    y[3] = a[0]|b[0];
  adder a0(.x(a),.y(b)); //1,8 .s unconn
endmodule

module adder(input [3:0] x,
  input [3:0] y, output [3:0] s);
  assign s = x + y;
endmodule
