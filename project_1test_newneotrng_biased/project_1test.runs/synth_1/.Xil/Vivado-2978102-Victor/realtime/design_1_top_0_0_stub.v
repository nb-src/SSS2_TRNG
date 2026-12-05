// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "top,Vivado 2022.2" *)
module design_1_top_0_0(clk, reset_n, enable_trng, ena, wea, addra, dina, 
  douta, rsta_busy, rstb_busy, bram_full);
  input clk;
  input reset_n;
  input enable_trng;
  input ena;
  input [3:0]wea;
  input [31:0]addra;
  input [31:0]dina;
  output [31:0]douta;
  output rsta_busy;
  output rstb_busy;
  output bram_full;
endmodule
