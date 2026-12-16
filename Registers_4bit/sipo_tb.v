module sipo_tb;
reg clk,rst,enb,s_in;
wire [3:0] p_out;
sipo dut(clk, rst, enb,s_in, p_out);
initial begin
{clk,rst,enb,s_in}=0;
end 

always #5 clk=~clk;
initial begin
#2; rst=1;
#4; rst=0;
#4; s_in=1;
#10; s_in=1;
#10; s_in=1;
#10; s_in=1;
#10; enb=1;
#10;
$finish;
end
endmodule
