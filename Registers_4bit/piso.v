module piso(
input clk,rst,load,
input [3:0] p_in,
output reg s_out
);
reg [3:0]temp;

always @(posedge clk) begin
if(rst)begin
temp<=4'b0000;
end

else if(load)begin
temp<=p_in;
end

else if(!load) begin
temp<={1'b0,temp[3:1]};
s_out<=temp[0];                                //Right shift PISO
end

end
endmodule
