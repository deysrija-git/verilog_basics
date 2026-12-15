module d_ff(
input d_in,rst,clk,
output reg q,qbar
);
always@(posedge clk)begin
if(rst)begin
q<=1'b0;
qbar<=1'b1;
end
else begin 
q<=d_in;
qbar<= ~d_in;
end
end
endmodule
