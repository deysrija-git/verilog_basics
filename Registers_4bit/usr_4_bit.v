module usr_4_bit(
  input clk, rst, load, shift, s_in,
  input [1:0] mode,
  input [3:0] p_in,
  output s_out,
  output [3:0] p_out
);
  reg [3:0] temp;

  assign p_out = temp;      // parallel output (used in SIPO / PIPO)
  assign s_out = temp[0];   // serial output (used in SISO / PISO)

  always @(posedge clk) begin
    if (rst)
      temp <= 4'b0000;
            
    else begin
      case (mode)
        2'b00, 2'b01:           // SISO, SIPO
          if (shift) temp <= {s_in, temp[3:1]};
        2'b10:                  // PISO
          if (load)       temp <= p_in;
          else if (shift) temp <= {1'b0, temp[3:1]};
        2'b11:                  // PIPO
          if (load) temp <= p_in;
      endcase
    end
  end
endmodule
