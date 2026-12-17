module piso_tb;
reg clk,rst,load;
reg [3:0]p_in;
wire s_out;
piso dut(clk,rst,load,p_in, s_out);
initial begin 
{clk,rst,load,p_in}=0;
end

always #5 clk=~clk;
initial begin
#2; rst=1;
#2; load =1;
#4; rst=0;
#2; p_in=4'b1001;
#10; load=0;
#40;
$finish;
end
endmodule
