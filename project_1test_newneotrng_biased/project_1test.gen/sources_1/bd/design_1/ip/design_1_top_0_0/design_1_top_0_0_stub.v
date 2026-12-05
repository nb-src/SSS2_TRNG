// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Sat Dec  5 12:52:09 2026
// Host        : Victor running 64-bit unknown
// Command     : write_verilog -force -mode synth_stub
//               /home/nick/uni/SSS/SSS2_TRNG/project_1test_newneotrng_biased/project_1test.gen/sources_1/bd/design_1/ip/design_1_top_0_0/design_1_top_0_0_stub.v
// Design      : design_1_top_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "top,Vivado 2022.2" *)
module design_1_top_0_0(clk, reset_n, enable_trng, ena, wea, addra, dina, 
  douta, rsta_busy, rstb_busy, bram_full)
/* synthesis syn_black_box black_box_pad_pin="clk,reset_n,enable_trng,ena,wea[3:0],addra[31:0],dina[31:0],douta[31:0],rsta_busy,rstb_busy,bram_full" */;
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
