module t_latch(
input t,enb,rst,
output reg q, qbar
);
always@(*)begin
if(enb)begin

if(rst)begin
q<=1'b0;
qbar<=1'b1;
end

else if(t==1'b0)begin
q<=q;
qbar<=qbar;
end

else if(t==1'b1)begin
q<=~q;
qbar<=~qbar;
end
end
end
endmodule
