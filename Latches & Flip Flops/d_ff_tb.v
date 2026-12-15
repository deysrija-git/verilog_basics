module d_ff_tb;
reg d_in, rst,clk;
wire q,qbar;
d_ff dut(d_in, rst, clk, q, qbar);
initial begin
{d_in, clk, rst}=0;
end 

always #10 clk=~clk;
initial begin
#4 rst=1;
#5 rst=0;
#2 d_in=0;
#5 rst=1;
#5 rst=0;
#2 d_in=1;
#5;
$finish;
end
endmodule
