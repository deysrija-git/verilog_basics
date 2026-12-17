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

else if(!enb)begin                  //When enb is LOW--Shifting occurs
temp<={temp[2:0],s_in};           //When enb is HIGH--Parallel output loaded
end

else if(enb) begin
p_out<=temp;
end 
end
endmodule
