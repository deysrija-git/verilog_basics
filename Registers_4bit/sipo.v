//Left shift SIPO
module sipo(
input clk, rst,enb, s_in,
output reg [3:0] p_out
);
reg [3:0] temp;

always@(posedge clk) begin

if(rst)begin
temp<=4'b0000;
end

else if(!enb)begin
temp<={temp[2:0],s_in};
end

else if(enb) begin
p_out<=temp;
end 
end
endmodule
