module jk_ff(
input j,k,clk,rst,    
output reg q, qbar
);

always@(posedge clk)begin       //Since its sensitive to only clk and not reset,so reset synchronises with the clk signal
                                  // and hence its synchronous reset jk flip flop

if(rst)begin
q<=1'b0;
qbar<=1'b1;
end 

else if(j==0 && k==1) begin
q<=1'b0;
qbar<=1'b1;
end 

else if(j==1 && k==0)begin
q<=1'b1;
qbar<=1'b0;
end 

else if(j==1 && k==1)begin     // j=0,k=0 case isn't written explicitly as it will by default give the previous values as output(hold state)
q<=~q;
qbar<=~qbar;
end 

end

endmodule
