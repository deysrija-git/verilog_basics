module jk_ff_tb;
reg j,k,clk,rst;
wire q, qbar;
jk_ff dut(j,k,clk,rst,q,qbar);
integer a;

initial begin
{j,k,rst,clk}=0;
end 

always #10 clk=~clk;
initial begin
for(a=0; a<8; a=a+1)begin
@(negedge clk);
{rst,j,k}=a;
@(posedge clk);
#5;

end
$finish;
end

initial begin
    $monitor("Time=%0t rst=%b j=%b k=%b clk=%b q=%b qbar=%b",
             $time,rst,j,k,clk,q,qbar);
end

endmodule
