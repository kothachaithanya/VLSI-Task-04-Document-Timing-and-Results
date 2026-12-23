module controller(
  input wire reset,
  input wire enable,
  input wire input_a,
  input wire input_b,
  output wire result
);
  assign result=(~reset) & enable & input_a & input_b;
endmodule