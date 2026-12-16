module siso_tb;
reg s_in, clk,enb,rst;
wire s_out;
siso dut(s_in,clk,rst,enb,s_out);
initial begin
{s_in, clk,rst,enb}=0;
end 

always #5 clk=~clk;
initial begin
#3; rst=1;
#3; rst=0;
#2;enb=1;
#2; s_in=1;
#10; s_in=1;
#10; s_in=1;
#10; s_in=1;
#50;
$finish;
end

endmodule
