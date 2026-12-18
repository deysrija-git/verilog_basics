module pipo_tb;
reg clk, rst, load;
reg [3:0]p_in;
wire [3:0] p_out;
pipo dut(clk,rst,load,p_in,p_out);
initial begin
{clk,rst,load,p_in}=0;
end

always #5 clk=~clk;
initial begin
#2; rst=1;
#4;rst=0;
#4; load=1;
    p_in=4'b1011;
#10; load=0;
#10;
$finish;
end
endmodule
