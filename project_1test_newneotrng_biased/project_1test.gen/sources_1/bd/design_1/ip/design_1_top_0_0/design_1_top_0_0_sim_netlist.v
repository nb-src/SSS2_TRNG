// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Sat Dec  5 14:25:44 2026
// Host        : Victor running 64-bit unknown
// Command     : write_verilog -force -mode funcsim
//               /home/nick/uni/SSS/SSS2_TRNG/project_1test_newneotrng_biased/project_1test.gen/sources_1/bd/design_1/ip/design_1_top_0_0/design_1_top_0_0_sim_netlist.v
// Design      : design_1_top_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_top_0_0,top,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "top,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module design_1_top_0_0
   (clk,
    reset_n,
    enable_trng,
    ena,
    wea,
    addra,
    dina,
    douta,
    rsta_busy,
    rstb_busy,
    bram_full);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset_n;
  input enable_trng;
  input ena;
  input [3:0]wea;
  input [31:0]addra;
  input [31:0]dina;
  output [31:0]douta;
  output rsta_busy;
  output rstb_busy;
  output bram_full;

  wire [31:0]addra;
  wire bram_full;
  wire clk;
  wire [31:0]dina;
  wire [31:0]douta;
  wire ena;
  wire enable_trng;
  wire reset_n;
  wire rsta_busy;
  wire rstb_busy;
  wire [3:0]wea;

  (* NUM_CELLS = "20" *) 
  (* NUM_INV_START = "33" *) 
  (* NUM_RAW_BITS = "128" *) 
  (* SIM_MODE = "1'b0" *) 
  design_1_top_0_0_top inst
       (.addra(addra),
        .bram_full(bram_full),
        .clk(clk),
        .dina(dina),
        .douta(douta),
        .ena(ena),
        .enable_trng(enable_trng),
        .reset_n(reset_n),
        .rsta_busy(rsta_busy),
        .rstb_busy(rstb_busy),
        .wea(wea));
endmodule

(* ORIG_REF_NAME = "blk_mem_gen_0" *) (* X_CORE_INFO = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
module design_1_top_0_0_blk_mem_gen_0
   (clka,
    rsta,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    rstb,
    enb,
    web,
    addrb,
    dinb,
    doutb,
    rsta_busy,
    rstb_busy);
  input clka;
  input rsta;
  input ena;
  input [3:0]wea;
  input [31:0]addra;
  input [31:0]dina;
  output [31:0]douta;
  input clkb;
  input rstb;
  input enb;
  input [3:0]web;
  input [31:0]addrb;
  input [31:0]dinb;
  output [31:0]doutb;
  output rsta_busy;
  output rstb_busy;


endmodule

(* ORIG_REF_NAME = "dma_to_bram_bridge" *) 
module design_1_top_0_0_dma_to_bram_bridge
   (enb,
    full_reg_0,
    enable_trng_0,
    \dinb_reg[31]_0 ,
    \addrb_reg[11]_0 ,
    \web_reg[3]_0 ,
    clk,
    rstb,
    Q,
    enable_trng,
    \dinb_reg[31]_1 );
  output enb;
  output full_reg_0;
  output enable_trng_0;
  output [31:0]\dinb_reg[31]_0 ;
  output [9:0]\addrb_reg[11]_0 ;
  output [3:0]\web_reg[3]_0 ;
  input clk;
  input rstb;
  input [0:0]Q;
  input enable_trng;
  input [7:0]\dinb_reg[31]_1 ;

  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire [0:0]Q;
  wire \addrb[11]_i_1_n_0 ;
  wire [9:0]\addrb_reg[11]_0 ;
  wire address_counter;
  wire \address_counter[7]_i_2_n_0 ;
  wire \address_counter[9]_i_3_n_0 ;
  wire [9:0]address_counter_reg;
  wire byte_counter;
  wire \byte_counter[0]_i_1_n_0 ;
  wire \byte_counter[1]_i_1_n_0 ;
  wire \byte_counter_reg_n_0_[0] ;
  wire \byte_counter_reg_n_0_[1] ;
  wire clk;
  wire \dinb[15]_i_1_n_0 ;
  wire \dinb[23]_i_1_n_0 ;
  wire \dinb[31]_i_1_n_0 ;
  wire \dinb[7]_i_1_n_0 ;
  wire [31:0]\dinb_reg[31]_0 ;
  wire [7:0]\dinb_reg[31]_1 ;
  wire enable_trng;
  wire enable_trng_0;
  wire enb;
  wire enb_i_1_n_0;
  wire enb_i_2_n_0;
  wire full_i_1_n_0;
  wire full_i_2_n_0;
  wire full_reg_0;
  wire [9:0]p_0_in;
  wire rstb;
  wire \web[0]_i_1_n_0 ;
  wire \web[1]_i_1_n_0 ;
  wire \web[2]_i_1_n_0 ;
  wire \web[3]_i_1_n_0 ;
  wire [3:0]\web_reg[3]_0 ;

  LUT5 #(
    .INIT(32'hDDDD00D0)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(Q),
        .I1(full_reg_0),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(\FSM_onehot_state_reg_n_0_[1] ),
        .I4(byte_counter),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hF2F2F020)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(Q),
        .I1(full_reg_0),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(\FSM_onehot_state_reg_n_0_[1] ),
        .I4(byte_counter),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "NEXT_BYTE:100,IDLE:001,WRITE:010" *) 
  FDPE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .PRE(rstb),
        .Q(\FSM_onehot_state_reg_n_0_[0] ));
  (* FSM_ENCODED_STATES = "NEXT_BYTE:100,IDLE:001,WRITE:010" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[1] ));
  (* FSM_ENCODED_STATES = "NEXT_BYTE:100,IDLE:001,WRITE:010" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\FSM_onehot_state_reg_n_0_[1] ),
        .Q(byte_counter));
  LUT3 #(
    .INIT(8'h20)) 
    \addrb[11]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(full_reg_0),
        .I2(Q),
        .O(\addrb[11]_i_1_n_0 ));
  FDCE \addrb_reg[10] 
       (.C(clk),
        .CE(\addrb[11]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[8]),
        .Q(\addrb_reg[11]_0 [8]));
  FDCE \addrb_reg[11] 
       (.C(clk),
        .CE(\addrb[11]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[9]),
        .Q(\addrb_reg[11]_0 [9]));
  FDCE \addrb_reg[2] 
       (.C(clk),
        .CE(\addrb[11]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[0]),
        .Q(\addrb_reg[11]_0 [0]));
  FDCE \addrb_reg[3] 
       (.C(clk),
        .CE(\addrb[11]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[1]),
        .Q(\addrb_reg[11]_0 [1]));
  FDCE \addrb_reg[4] 
       (.C(clk),
        .CE(\addrb[11]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[2]),
        .Q(\addrb_reg[11]_0 [2]));
  FDCE \addrb_reg[5] 
       (.C(clk),
        .CE(\addrb[11]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[3]),
        .Q(\addrb_reg[11]_0 [3]));
  FDCE \addrb_reg[6] 
       (.C(clk),
        .CE(\addrb[11]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[4]),
        .Q(\addrb_reg[11]_0 [4]));
  FDCE \addrb_reg[7] 
       (.C(clk),
        .CE(\addrb[11]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[5]),
        .Q(\addrb_reg[11]_0 [5]));
  FDCE \addrb_reg[8] 
       (.C(clk),
        .CE(\addrb[11]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[6]),
        .Q(\addrb_reg[11]_0 [6]));
  FDCE \addrb_reg[9] 
       (.C(clk),
        .CE(\addrb[11]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[7]),
        .Q(\addrb_reg[11]_0 [7]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \address_counter[0]_i_1 
       (.I0(address_counter_reg[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \address_counter[1]_i_1 
       (.I0(address_counter_reg[0]),
        .I1(address_counter_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \address_counter[2]_i_1 
       (.I0(address_counter_reg[0]),
        .I1(address_counter_reg[1]),
        .I2(address_counter_reg[2]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \address_counter[3]_i_1 
       (.I0(address_counter_reg[3]),
        .I1(address_counter_reg[0]),
        .I2(address_counter_reg[1]),
        .I3(address_counter_reg[2]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \address_counter[4]_i_1 
       (.I0(address_counter_reg[4]),
        .I1(address_counter_reg[2]),
        .I2(address_counter_reg[1]),
        .I3(address_counter_reg[0]),
        .I4(address_counter_reg[3]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \address_counter[5]_i_1 
       (.I0(address_counter_reg[5]),
        .I1(address_counter_reg[3]),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[2]),
        .I4(address_counter_reg[1]),
        .I5(address_counter_reg[0]),
        .O(p_0_in[5]));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \address_counter[6]_i_1 
       (.I0(address_counter_reg[6]),
        .I1(\address_counter[7]_i_2_n_0 ),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[3]),
        .I4(address_counter_reg[5]),
        .O(p_0_in[6]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \address_counter[7]_i_1 
       (.I0(address_counter_reg[7]),
        .I1(address_counter_reg[5]),
        .I2(address_counter_reg[3]),
        .I3(address_counter_reg[4]),
        .I4(\address_counter[7]_i_2_n_0 ),
        .I5(address_counter_reg[6]),
        .O(p_0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \address_counter[7]_i_2 
       (.I0(address_counter_reg[2]),
        .I1(address_counter_reg[1]),
        .I2(address_counter_reg[0]),
        .O(\address_counter[7]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6AAA)) 
    \address_counter[8]_i_1 
       (.I0(address_counter_reg[8]),
        .I1(address_counter_reg[7]),
        .I2(address_counter_reg[6]),
        .I3(\address_counter[9]_i_3_n_0 ),
        .O(p_0_in[8]));
  LUT3 #(
    .INIT(8'h80)) 
    \address_counter[9]_i_1 
       (.I0(byte_counter),
        .I1(\byte_counter_reg_n_0_[1] ),
        .I2(\byte_counter_reg_n_0_[0] ),
        .O(address_counter));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \address_counter[9]_i_2 
       (.I0(address_counter_reg[9]),
        .I1(address_counter_reg[8]),
        .I2(address_counter_reg[6]),
        .I3(address_counter_reg[7]),
        .I4(\address_counter[9]_i_3_n_0 ),
        .O(p_0_in[9]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \address_counter[9]_i_3 
       (.I0(address_counter_reg[5]),
        .I1(address_counter_reg[3]),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[2]),
        .I4(address_counter_reg[1]),
        .I5(address_counter_reg[0]),
        .O(\address_counter[9]_i_3_n_0 ));
  FDCE \address_counter_reg[0] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(p_0_in[0]),
        .Q(address_counter_reg[0]));
  FDCE \address_counter_reg[1] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(p_0_in[1]),
        .Q(address_counter_reg[1]));
  FDCE \address_counter_reg[2] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(p_0_in[2]),
        .Q(address_counter_reg[2]));
  FDCE \address_counter_reg[3] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(p_0_in[3]),
        .Q(address_counter_reg[3]));
  FDCE \address_counter_reg[4] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(p_0_in[4]),
        .Q(address_counter_reg[4]));
  FDCE \address_counter_reg[5] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(p_0_in[5]),
        .Q(address_counter_reg[5]));
  FDCE \address_counter_reg[6] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(p_0_in[6]),
        .Q(address_counter_reg[6]));
  FDCE \address_counter_reg[7] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(p_0_in[7]),
        .Q(address_counter_reg[7]));
  FDCE \address_counter_reg[8] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(p_0_in[8]),
        .Q(address_counter_reg[8]));
  FDCE \address_counter_reg[9] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(p_0_in[9]),
        .Q(address_counter_reg[9]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \byte_counter[0]_i_1 
       (.I0(byte_counter),
        .I1(\byte_counter_reg_n_0_[0] ),
        .O(\byte_counter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \byte_counter[1]_i_1 
       (.I0(\byte_counter_reg_n_0_[0] ),
        .I1(byte_counter),
        .I2(\byte_counter_reg_n_0_[1] ),
        .O(\byte_counter[1]_i_1_n_0 ));
  FDCE \byte_counter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\byte_counter[0]_i_1_n_0 ),
        .Q(\byte_counter_reg_n_0_[0] ));
  FDCE \byte_counter_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\byte_counter[1]_i_1_n_0 ),
        .Q(\byte_counter_reg_n_0_[1] ));
  LUT6 #(
    .INIT(64'h0000000000E00000)) 
    \dinb[15]_i_1 
       (.I0(byte_counter),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(Q),
        .I3(full_reg_0),
        .I4(\byte_counter_reg_n_0_[0] ),
        .I5(\byte_counter_reg_n_0_[1] ),
        .O(\dinb[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000E00000)) 
    \dinb[23]_i_1 
       (.I0(byte_counter),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(Q),
        .I3(full_reg_0),
        .I4(\byte_counter_reg_n_0_[1] ),
        .I5(\byte_counter_reg_n_0_[0] ),
        .O(\dinb[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00E0000000000000)) 
    \dinb[31]_i_1 
       (.I0(byte_counter),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(Q),
        .I3(full_reg_0),
        .I4(\byte_counter_reg_n_0_[0] ),
        .I5(\byte_counter_reg_n_0_[1] ),
        .O(\dinb[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0004000400040000)) 
    \dinb[7]_i_1 
       (.I0(full_reg_0),
        .I1(Q),
        .I2(\byte_counter_reg_n_0_[1] ),
        .I3(\byte_counter_reg_n_0_[0] ),
        .I4(byte_counter),
        .I5(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\dinb[7]_i_1_n_0 ));
  FDCE \dinb_reg[0] 
       (.C(clk),
        .CE(\dinb[7]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [0]),
        .Q(\dinb_reg[31]_0 [0]));
  FDCE \dinb_reg[10] 
       (.C(clk),
        .CE(\dinb[15]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [2]),
        .Q(\dinb_reg[31]_0 [10]));
  FDCE \dinb_reg[11] 
       (.C(clk),
        .CE(\dinb[15]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [3]),
        .Q(\dinb_reg[31]_0 [11]));
  FDCE \dinb_reg[12] 
       (.C(clk),
        .CE(\dinb[15]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [4]),
        .Q(\dinb_reg[31]_0 [12]));
  FDCE \dinb_reg[13] 
       (.C(clk),
        .CE(\dinb[15]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [5]),
        .Q(\dinb_reg[31]_0 [13]));
  FDCE \dinb_reg[14] 
       (.C(clk),
        .CE(\dinb[15]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [6]),
        .Q(\dinb_reg[31]_0 [14]));
  FDCE \dinb_reg[15] 
       (.C(clk),
        .CE(\dinb[15]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [7]),
        .Q(\dinb_reg[31]_0 [15]));
  FDCE \dinb_reg[16] 
       (.C(clk),
        .CE(\dinb[23]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [0]),
        .Q(\dinb_reg[31]_0 [16]));
  FDCE \dinb_reg[17] 
       (.C(clk),
        .CE(\dinb[23]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [1]),
        .Q(\dinb_reg[31]_0 [17]));
  FDCE \dinb_reg[18] 
       (.C(clk),
        .CE(\dinb[23]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [2]),
        .Q(\dinb_reg[31]_0 [18]));
  FDCE \dinb_reg[19] 
       (.C(clk),
        .CE(\dinb[23]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [3]),
        .Q(\dinb_reg[31]_0 [19]));
  FDCE \dinb_reg[1] 
       (.C(clk),
        .CE(\dinb[7]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [1]),
        .Q(\dinb_reg[31]_0 [1]));
  FDCE \dinb_reg[20] 
       (.C(clk),
        .CE(\dinb[23]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [4]),
        .Q(\dinb_reg[31]_0 [20]));
  FDCE \dinb_reg[21] 
       (.C(clk),
        .CE(\dinb[23]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [5]),
        .Q(\dinb_reg[31]_0 [21]));
  FDCE \dinb_reg[22] 
       (.C(clk),
        .CE(\dinb[23]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [6]),
        .Q(\dinb_reg[31]_0 [22]));
  FDCE \dinb_reg[23] 
       (.C(clk),
        .CE(\dinb[23]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [7]),
        .Q(\dinb_reg[31]_0 [23]));
  FDCE \dinb_reg[24] 
       (.C(clk),
        .CE(\dinb[31]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [0]),
        .Q(\dinb_reg[31]_0 [24]));
  FDCE \dinb_reg[25] 
       (.C(clk),
        .CE(\dinb[31]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [1]),
        .Q(\dinb_reg[31]_0 [25]));
  FDCE \dinb_reg[26] 
       (.C(clk),
        .CE(\dinb[31]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [2]),
        .Q(\dinb_reg[31]_0 [26]));
  FDCE \dinb_reg[27] 
       (.C(clk),
        .CE(\dinb[31]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [3]),
        .Q(\dinb_reg[31]_0 [27]));
  FDCE \dinb_reg[28] 
       (.C(clk),
        .CE(\dinb[31]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [4]),
        .Q(\dinb_reg[31]_0 [28]));
  FDCE \dinb_reg[29] 
       (.C(clk),
        .CE(\dinb[31]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [5]),
        .Q(\dinb_reg[31]_0 [29]));
  FDCE \dinb_reg[2] 
       (.C(clk),
        .CE(\dinb[7]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [2]),
        .Q(\dinb_reg[31]_0 [2]));
  FDCE \dinb_reg[30] 
       (.C(clk),
        .CE(\dinb[31]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [6]),
        .Q(\dinb_reg[31]_0 [30]));
  FDCE \dinb_reg[31] 
       (.C(clk),
        .CE(\dinb[31]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [7]),
        .Q(\dinb_reg[31]_0 [31]));
  FDCE \dinb_reg[3] 
       (.C(clk),
        .CE(\dinb[7]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [3]),
        .Q(\dinb_reg[31]_0 [3]));
  FDCE \dinb_reg[4] 
       (.C(clk),
        .CE(\dinb[7]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [4]),
        .Q(\dinb_reg[31]_0 [4]));
  FDCE \dinb_reg[5] 
       (.C(clk),
        .CE(\dinb[7]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [5]),
        .Q(\dinb_reg[31]_0 [5]));
  FDCE \dinb_reg[6] 
       (.C(clk),
        .CE(\dinb[7]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [6]),
        .Q(\dinb_reg[31]_0 [6]));
  FDCE \dinb_reg[7] 
       (.C(clk),
        .CE(\dinb[7]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [7]),
        .Q(\dinb_reg[31]_0 [7]));
  FDCE \dinb_reg[8] 
       (.C(clk),
        .CE(\dinb[15]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [0]),
        .Q(\dinb_reg[31]_0 [8]));
  FDCE \dinb_reg[9] 
       (.C(clk),
        .CE(\dinb[15]_i_1_n_0 ),
        .CLR(rstb),
        .D(\dinb_reg[31]_1 [1]),
        .Q(\dinb_reg[31]_0 [9]));
  LUT5 #(
    .INIT(32'hAAAAFEAA)) 
    enb_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(byte_counter),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(Q),
        .I4(full_reg_0),
        .O(enb_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h4440)) 
    enb_i_2
       (.I0(full_reg_0),
        .I1(Q),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(byte_counter),
        .O(enb_i_2_n_0));
  FDCE enb_reg
       (.C(clk),
        .CE(enb_i_1_n_0),
        .CLR(rstb),
        .D(enb_i_2_n_0),
        .Q(enb));
  LUT6 #(
    .INIT(64'hFFFFFFFF80000000)) 
    full_i_1
       (.I0(\byte_counter_reg_n_0_[0] ),
        .I1(\byte_counter_reg_n_0_[1] ),
        .I2(byte_counter),
        .I3(address_counter_reg[9]),
        .I4(full_i_2_n_0),
        .I5(full_reg_0),
        .O(full_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    full_i_2
       (.I0(\address_counter[9]_i_3_n_0 ),
        .I1(address_counter_reg[7]),
        .I2(address_counter_reg[6]),
        .I3(address_counter_reg[8]),
        .O(full_i_2_n_0));
  FDCE full_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(full_i_1_n_0),
        .Q(full_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h2)) 
    sample_en_i_1
       (.I0(enable_trng),
        .I1(full_reg_0),
        .O(enable_trng_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h1110)) 
    \web[0]_i_1 
       (.I0(\byte_counter_reg_n_0_[1] ),
        .I1(\byte_counter_reg_n_0_[0] ),
        .I2(byte_counter),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\web[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h00E0)) 
    \web[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(byte_counter),
        .I2(\byte_counter_reg_n_0_[0] ),
        .I3(\byte_counter_reg_n_0_[1] ),
        .O(\web[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h00E0)) 
    \web[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(byte_counter),
        .I2(\byte_counter_reg_n_0_[1] ),
        .I3(\byte_counter_reg_n_0_[0] ),
        .O(\web[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \web[3]_i_1 
       (.I0(\byte_counter_reg_n_0_[0] ),
        .I1(\byte_counter_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(byte_counter),
        .O(\web[3]_i_1_n_0 ));
  FDCE \web_reg[0] 
       (.C(clk),
        .CE(enb_i_1_n_0),
        .CLR(rstb),
        .D(\web[0]_i_1_n_0 ),
        .Q(\web_reg[3]_0 [0]));
  FDCE \web_reg[1] 
       (.C(clk),
        .CE(enb_i_1_n_0),
        .CLR(rstb),
        .D(\web[1]_i_1_n_0 ),
        .Q(\web_reg[3]_0 [1]));
  FDCE \web_reg[2] 
       (.C(clk),
        .CE(enb_i_1_n_0),
        .CLR(rstb),
        .D(\web[2]_i_1_n_0 ),
        .Q(\web_reg[3]_0 [2]));
  FDCE \web_reg[3] 
       (.C(clk),
        .CE(enb_i_1_n_0),
        .CLR(rstb),
        .D(\web[3]_i_1_n_0 ),
        .Q(\web_reg[3]_0 [3]));
endmodule

(* ORIG_REF_NAME = "neoTRNG" *) 
module design_1_top_0_0_neoTRNG
   (rstb,
    Q,
    \sample_sreg_reg[7]_0 ,
    sample_en_reg_0,
    clk,
    reset_n);
  output rstb;
  output [0:0]Q;
  output [7:0]\sample_sreg_reg[7]_0 ;
  input sample_en_reg_0;
  input clk;
  input reset_n;

  wire [0:0]Q;
  wire cell_rnd_19;
  wire clk;
  wire en_o;
  wire \entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[10].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[10].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[11].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[11].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[12].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[12].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[12].neoTRNG_cell_inst_n_2 ;
  wire \entropy_cell_gen[13].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[13].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[14].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[14].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[14].neoTRNG_cell_inst_n_2 ;
  wire \entropy_cell_gen[15].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[15].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[16].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[16].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[17].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[17].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[18].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[18].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[18].neoTRNG_cell_inst_n_2 ;
  wire \entropy_cell_gen[1].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[1].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[1].neoTRNG_cell_inst_n_2 ;
  wire \entropy_cell_gen[1].neoTRNG_cell_inst_n_3 ;
  wire \entropy_cell_gen[1].neoTRNG_cell_inst_n_4 ;
  wire \entropy_cell_gen[2].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[3].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[3].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[4].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[4].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[5].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[5].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[6].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[6].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[7].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[7].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[8].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[8].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[8].neoTRNG_cell_inst_n_2 ;
  wire \entropy_cell_gen[9].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[9].neoTRNG_cell_inst_n_1 ;
  wire [7:0]p_0_in;
  wire reset_n;
  wire rnd_o;
  wire rnd_o11_in;
  wire rnd_o12_in;
  wire rnd_o13_in;
  wire rnd_o14_in;
  wire rnd_o15_in;
  wire rnd_o16_in;
  wire rnd_o1_in;
  wire rnd_o2_in;
  wire rnd_o3_in;
  wire rnd_o5_in;
  wire rnd_o7_in;
  wire rnd_o8_in;
  wire rnd_o9_in;
  wire rstb;
  wire \sample_cnt[4]_i_2_n_0 ;
  wire \sample_cnt[5]_i_2_n_0 ;
  wire \sample_cnt[7]_i_2_n_0 ;
  wire \sample_cnt_reg_n_0_[0] ;
  wire \sample_cnt_reg_n_0_[1] ;
  wire \sample_cnt_reg_n_0_[2] ;
  wire \sample_cnt_reg_n_0_[3] ;
  wire \sample_cnt_reg_n_0_[4] ;
  wire \sample_cnt_reg_n_0_[5] ;
  wire \sample_cnt_reg_n_0_[6] ;
  wire sample_en;
  wire sample_en_reg_0;
  wire \sample_sreg[3]_i_1_n_0 ;
  wire \sample_sreg[4]_i_1_n_0 ;
  wire \sample_sreg[5]_i_1_n_0 ;
  wire \sample_sreg[6]_i_1_n_0 ;
  wire \sample_sreg[7]_i_1_n_0 ;
  wire [7:0]\sample_sreg_reg[7]_0 ;

  design_1_top_0_0_neoTRNG_cell \entropy_cell_gen[0].neoTRNG_cell_inst 
       (.Q(en_o),
        .clk(clk),
        .sample_en(sample_en),
        .\sreg_reg[32]_0 (\entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (rstb),
        .\sync_reg[1]_0 (rnd_o));
  design_1_top_0_0_neoTRNG_cell__parameterized19 \entropy_cell_gen[10].neoTRNG_cell_inst 
       (.Q(\entropy_cell_gen[10].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[0]_0 (\entropy_cell_gen[9].neoTRNG_cell_inst_n_0 ),
        .\sreg_reg[52]_0 (\entropy_cell_gen[10].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[9].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o8_in));
  design_1_top_0_0_neoTRNG_cell__parameterized21 \entropy_cell_gen[11].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[10].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[11].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[54]_0 (\entropy_cell_gen[11].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[10].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o7_in));
  design_1_top_0_0_neoTRNG_cell__parameterized23 \entropy_cell_gen[12].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[11].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[12].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sample_sreg[2]_i_2 (rnd_o5_in),
        .\sample_sreg[2]_i_2_0 (rnd_o12_in),
        .\sample_sreg[2]_i_2_1 (rnd_o11_in),
        .\sreg_reg[56]_0 (\entropy_cell_gen[12].neoTRNG_cell_inst_n_2 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[11].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (\entropy_cell_gen[12].neoTRNG_cell_inst_n_1 ));
  design_1_top_0_0_neoTRNG_cell__parameterized25 \entropy_cell_gen[13].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[12].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[13].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[58]_0 (\entropy_cell_gen[13].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[12].neoTRNG_cell_inst_n_2 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o5_in));
  design_1_top_0_0_neoTRNG_cell__parameterized27 \entropy_cell_gen[14].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[13].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[14].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sample_sreg[2]_i_2 (rnd_o3_in),
        .\sample_sreg[2]_i_2_0 (rnd_o2_in),
        .\sample_sreg[2]_i_2_1 (rnd_o1_in),
        .\sreg_reg[60]_0 (\entropy_cell_gen[14].neoTRNG_cell_inst_n_2 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[13].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (\entropy_cell_gen[14].neoTRNG_cell_inst_n_1 ));
  design_1_top_0_0_neoTRNG_cell__parameterized29 \entropy_cell_gen[15].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[14].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[15].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[62]_0 (\entropy_cell_gen[15].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[14].neoTRNG_cell_inst_n_2 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o3_in));
  design_1_top_0_0_neoTRNG_cell__parameterized31 \entropy_cell_gen[16].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[15].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[16].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[64]_0 (\entropy_cell_gen[16].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[15].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o2_in));
  design_1_top_0_0_neoTRNG_cell__parameterized33 \entropy_cell_gen[17].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[16].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[17].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[66]_0 (\entropy_cell_gen[17].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[16].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o1_in));
  design_1_top_0_0_neoTRNG_cell__parameterized35 \entropy_cell_gen[18].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[17].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[18].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sample_sreg[2]_i_2 (cell_rnd_19),
        .\sample_sreg[2]_i_2_0 (rnd_o),
        .\sample_sreg[2]_i_2_1 (\sample_sreg_reg[7]_0 [7]),
        .\sreg_reg[68]_0 (\entropy_cell_gen[18].neoTRNG_cell_inst_n_2 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[17].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (\entropy_cell_gen[18].neoTRNG_cell_inst_n_1 ));
  design_1_top_0_0_neoTRNG_cell__parameterized37 \entropy_cell_gen[19].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[18].neoTRNG_cell_inst_n_0 ),
        .Q(cell_rnd_19),
        .clk(clk),
        .reset_n(reset_n),
        .reset_n_0(rstb),
        .\sync_reg[0]_0 (\entropy_cell_gen[18].neoTRNG_cell_inst_n_2 ));
  design_1_top_0_0_neoTRNG_cell__parameterized1 \entropy_cell_gen[1].neoTRNG_cell_inst 
       (.D({\entropy_cell_gen[1].neoTRNG_cell_inst_n_1 ,\entropy_cell_gen[1].neoTRNG_cell_inst_n_2 ,\entropy_cell_gen[1].neoTRNG_cell_inst_n_3 }),
        .Q(\entropy_cell_gen[1].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .sample_en(sample_en),
        .\sample_sreg[2]_i_2_0 (rnd_o15_in),
        .\sample_sreg[2]_i_2_1 (rnd_o16_in),
        .\sample_sreg[2]_i_2_2 (rnd_o13_in),
        .\sample_sreg[2]_i_2_3 (rnd_o14_in),
        .\sample_sreg_reg[2] (Q),
        .\sample_sreg_reg[2]_0 (\sample_sreg_reg[7]_0 [1:0]),
        .\sample_sreg_reg[2]_1 (\entropy_cell_gen[18].neoTRNG_cell_inst_n_1 ),
        .\sample_sreg_reg[2]_2 (\entropy_cell_gen[14].neoTRNG_cell_inst_n_1 ),
        .\sample_sreg_reg[2]_3 (\entropy_cell_gen[8].neoTRNG_cell_inst_n_1 ),
        .\sample_sreg_reg[2]_4 (\entropy_cell_gen[12].neoTRNG_cell_inst_n_1 ),
        .\sreg_reg[0]_0 (en_o),
        .\sreg_reg[34]_0 (\entropy_cell_gen[1].neoTRNG_cell_inst_n_4 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb));
  design_1_top_0_0_neoTRNG_cell__parameterized3 \entropy_cell_gen[2].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[1].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[2].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[36]_0 (\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[1].neoTRNG_cell_inst_n_4 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o16_in));
  design_1_top_0_0_neoTRNG_cell__parameterized5 \entropy_cell_gen[3].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[2].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[3].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[38]_0 (\entropy_cell_gen[3].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o15_in));
  design_1_top_0_0_neoTRNG_cell__parameterized7 \entropy_cell_gen[4].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[3].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[4].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[40]_0 (\entropy_cell_gen[4].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[3].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o14_in));
  design_1_top_0_0_neoTRNG_cell__parameterized9 \entropy_cell_gen[5].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[4].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[5].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[42]_0 (\entropy_cell_gen[5].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[4].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o13_in));
  design_1_top_0_0_neoTRNG_cell__parameterized11 \entropy_cell_gen[6].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[5].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[6].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[44]_0 (\entropy_cell_gen[6].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[5].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o12_in));
  design_1_top_0_0_neoTRNG_cell__parameterized13 \entropy_cell_gen[7].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[6].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[7].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[46]_0 (\entropy_cell_gen[7].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[6].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o11_in));
  design_1_top_0_0_neoTRNG_cell__parameterized15 \entropy_cell_gen[8].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[7].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[8].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sample_sreg[2]_i_2 (rnd_o9_in),
        .\sample_sreg[2]_i_2_0 (rnd_o8_in),
        .\sample_sreg[2]_i_2_1 (rnd_o7_in),
        .\sreg_reg[48]_0 (\entropy_cell_gen[8].neoTRNG_cell_inst_n_2 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[7].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (\entropy_cell_gen[8].neoTRNG_cell_inst_n_1 ));
  design_1_top_0_0_neoTRNG_cell__parameterized17 \entropy_cell_gen[9].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[8].neoTRNG_cell_inst_n_0 ),
        .Q(\entropy_cell_gen[9].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .\sreg_reg[50]_0 (\entropy_cell_gen[9].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[8].neoTRNG_cell_inst_n_2 ),
        .\sync_reg[0]_1 (rstb),
        .\sync_reg[1]_0 (rnd_o9_in));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \sample_cnt[0]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0440)) 
    \sample_cnt[1]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_cnt_reg_n_0_[1] ),
        .I3(\sample_cnt_reg_n_0_[0] ),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h04444000)) 
    \sample_cnt[2]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(\sample_cnt_reg_n_0_[1] ),
        .I4(\sample_cnt_reg_n_0_[2] ),
        .O(p_0_in[2]));
  LUT6 #(
    .INIT(64'h0444444440000000)) 
    \sample_cnt[3]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_cnt_reg_n_0_[1] ),
        .I3(\sample_cnt_reg_n_0_[0] ),
        .I4(\sample_cnt_reg_n_0_[2] ),
        .I5(\sample_cnt_reg_n_0_[3] ),
        .O(p_0_in[3]));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \sample_cnt[4]_i_1 
       (.I0(\sample_cnt[4]_i_2_n_0 ),
        .I1(\sample_cnt_reg_n_0_[2] ),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(\sample_cnt_reg_n_0_[1] ),
        .I4(\sample_cnt_reg_n_0_[3] ),
        .I5(\sample_cnt_reg_n_0_[4] ),
        .O(p_0_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \sample_cnt[4]_i_2 
       (.I0(sample_en),
        .I1(Q),
        .O(\sample_cnt[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h4004)) 
    \sample_cnt[5]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_cnt[5]_i_2_n_0 ),
        .I3(\sample_cnt_reg_n_0_[5] ),
        .O(p_0_in[5]));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \sample_cnt[5]_i_2 
       (.I0(\sample_cnt_reg_n_0_[3] ),
        .I1(\sample_cnt_reg_n_0_[1] ),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(\sample_cnt_reg_n_0_[2] ),
        .I4(\sample_cnt_reg_n_0_[4] ),
        .O(\sample_cnt[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h0440)) 
    \sample_cnt[6]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_cnt[7]_i_2_n_0 ),
        .I3(\sample_cnt_reg_n_0_[6] ),
        .O(p_0_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    \sample_cnt[7]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_cnt[7]_i_2_n_0 ),
        .I3(\sample_cnt_reg_n_0_[6] ),
        .O(p_0_in[7]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \sample_cnt[7]_i_2 
       (.I0(\sample_cnt_reg_n_0_[5] ),
        .I1(\sample_cnt_reg_n_0_[4] ),
        .I2(\sample_cnt_reg_n_0_[2] ),
        .I3(\sample_cnt_reg_n_0_[0] ),
        .I4(\sample_cnt_reg_n_0_[1] ),
        .I5(\sample_cnt_reg_n_0_[3] ),
        .O(\sample_cnt[7]_i_2_n_0 ));
  FDCE \sample_cnt_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(p_0_in[0]),
        .Q(\sample_cnt_reg_n_0_[0] ));
  FDCE \sample_cnt_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(p_0_in[1]),
        .Q(\sample_cnt_reg_n_0_[1] ));
  FDCE \sample_cnt_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(p_0_in[2]),
        .Q(\sample_cnt_reg_n_0_[2] ));
  FDCE \sample_cnt_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(p_0_in[3]),
        .Q(\sample_cnt_reg_n_0_[3] ));
  FDCE \sample_cnt_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(p_0_in[4]),
        .Q(\sample_cnt_reg_n_0_[4] ));
  FDCE \sample_cnt_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(p_0_in[5]),
        .Q(\sample_cnt_reg_n_0_[5] ));
  FDCE \sample_cnt_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(p_0_in[6]),
        .Q(\sample_cnt_reg_n_0_[6] ));
  FDCE \sample_cnt_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(p_0_in[7]),
        .Q(Q));
  FDCE sample_en_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sample_en_reg_0),
        .Q(sample_en));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \sample_sreg[3]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [2]),
        .I1(Q),
        .I2(sample_en),
        .O(\sample_sreg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \sample_sreg[4]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [3]),
        .I1(Q),
        .I2(sample_en),
        .O(\sample_sreg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \sample_sreg[5]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [4]),
        .I1(Q),
        .I2(sample_en),
        .O(\sample_sreg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \sample_sreg[6]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [5]),
        .I1(Q),
        .I2(sample_en),
        .O(\sample_sreg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h20)) 
    \sample_sreg[7]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [6]),
        .I1(Q),
        .I2(sample_en),
        .O(\sample_sreg[7]_i_1_n_0 ));
  FDCE \sample_sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\entropy_cell_gen[1].neoTRNG_cell_inst_n_3 ),
        .Q(\sample_sreg_reg[7]_0 [0]));
  FDCE \sample_sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\entropy_cell_gen[1].neoTRNG_cell_inst_n_2 ),
        .Q(\sample_sreg_reg[7]_0 [1]));
  FDCE \sample_sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\entropy_cell_gen[1].neoTRNG_cell_inst_n_1 ),
        .Q(\sample_sreg_reg[7]_0 [2]));
  FDCE \sample_sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\sample_sreg[3]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [3]));
  FDCE \sample_sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\sample_sreg[4]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [4]));
  FDCE \sample_sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\sample_sreg[5]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [5]));
  FDCE \sample_sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\sample_sreg[6]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [6]));
  FDCE \sample_sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\sample_sreg[7]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [7]));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell
   (Q,
    \sreg_reg[32]_0 ,
    \sync_reg[1]_0 ,
    sample_en,
    clk,
    \sync_reg[0]_0 );
  output [0:0]Q;
  output \sreg_reg[32]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input sample_en;
  input clk;
  input \sync_reg[0]_0 ;

  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [32:0]latch;
  wire \ring_osc_gen[0].latch_reg[0]_i_2_n_0 ;
  wire sample_en;
  wire [31:0]sreg;
  wire \sreg_reg[32]_0 ;
  wire \sync_reg[0]_0 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1 
       (.I0(latch[32]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2 
       (.I0(sample_en),
        .O(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__0 
       (.I0(Q),
        .O(\sreg_reg[32]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_32),
        .G(Q),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sample_en),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[31]),
        .Q(Q));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(latch[32]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_0 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized1
   (Q,
    D,
    \sreg_reg[34]_0 ,
    \sync_reg[0]_0 ,
    \sample_sreg_reg[2] ,
    sample_en,
    \sample_sreg_reg[2]_0 ,
    \sample_sreg_reg[2]_1 ,
    \sample_sreg_reg[2]_2 ,
    \sample_sreg_reg[2]_3 ,
    \sample_sreg_reg[2]_4 ,
    \sample_sreg[2]_i_2_0 ,
    \sample_sreg[2]_i_2_1 ,
    \sample_sreg[2]_i_2_2 ,
    \sample_sreg[2]_i_2_3 ,
    clk,
    \sync_reg[0]_1 ,
    \sreg_reg[0]_0 );
  output [0:0]Q;
  output [2:0]D;
  output \sreg_reg[34]_0 ;
  input \sync_reg[0]_0 ;
  input [0:0]\sample_sreg_reg[2] ;
  input sample_en;
  input [1:0]\sample_sreg_reg[2]_0 ;
  input \sample_sreg_reg[2]_1 ;
  input \sample_sreg_reg[2]_2 ;
  input \sample_sreg_reg[2]_3 ;
  input \sample_sreg_reg[2]_4 ;
  input [0:0]\sample_sreg[2]_i_2_0 ;
  input [0:0]\sample_sreg[2]_i_2_1 ;
  input [0:0]\sample_sreg[2]_i_2_2 ;
  input [0:0]\sample_sreg[2]_i_2_3 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]\sreg_reg[0]_0 ;

  wire [2:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [34:0]latch;
  wire rnd_o17_in;
  wire sample_en;
  wire [0:0]\sample_sreg[2]_i_2_0 ;
  wire [0:0]\sample_sreg[2]_i_2_1 ;
  wire [0:0]\sample_sreg[2]_i_2_2 ;
  wire [0:0]\sample_sreg[2]_i_2_3 ;
  wire \sample_sreg[2]_i_2_n_0 ;
  wire \sample_sreg[2]_i_3_n_0 ;
  wire [0:0]\sample_sreg_reg[2] ;
  wire [1:0]\sample_sreg_reg[2]_0 ;
  wire \sample_sreg_reg[2]_1 ;
  wire \sample_sreg_reg[2]_2 ;
  wire \sample_sreg_reg[2]_3 ;
  wire \sample_sreg_reg[2]_4 ;
  wire [33:0]sreg;
  wire [0:0]\sreg_reg[0]_0 ;
  wire \sreg_reg[34]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__0 
       (.I0(latch[34]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__1 
       (.I0(Q),
        .O(\sreg_reg[34]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__0 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__0 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__0 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__0 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__0 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__0 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__0 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__0 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__0 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__0 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__0 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__0 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__0 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__0 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__0 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__0 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__0 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__0 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__0 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__0 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__0 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__0 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__0 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__0 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__0 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(Q),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__0 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__0 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__0 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__0 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__0 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__0 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__0 
       (.I0(latch[8]),
        .O(inv_out_9));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \sample_sreg[0]_i_1 
       (.I0(\sample_sreg_reg[2] ),
        .I1(sample_en),
        .I2(\sample_sreg[2]_i_2_n_0 ),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h4004)) 
    \sample_sreg[1]_i_1 
       (.I0(\sample_sreg_reg[2] ),
        .I1(sample_en),
        .I2(\sample_sreg[2]_i_2_n_0 ),
        .I3(\sample_sreg_reg[2]_0 [0]),
        .O(D[1]));
  LUT4 #(
    .INIT(16'h4004)) 
    \sample_sreg[2]_i_1 
       (.I0(\sample_sreg_reg[2] ),
        .I1(sample_en),
        .I2(\sample_sreg[2]_i_2_n_0 ),
        .I3(\sample_sreg_reg[2]_0 [1]),
        .O(D[2]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \sample_sreg[2]_i_2 
       (.I0(\sample_sreg[2]_i_3_n_0 ),
        .I1(\sample_sreg_reg[2]_1 ),
        .I2(\sample_sreg_reg[2]_2 ),
        .I3(\sample_sreg_reg[2]_3 ),
        .I4(\sample_sreg_reg[2]_4 ),
        .O(\sample_sreg[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \sample_sreg[2]_i_3 
       (.I0(rnd_o17_in),
        .I1(\sample_sreg[2]_i_2_0 ),
        .I2(\sample_sreg[2]_i_2_1 ),
        .I3(\sample_sreg[2]_i_2_2 ),
        .I4(\sample_sreg[2]_i_2_3 ),
        .O(\sample_sreg[2]_i_3_n_0 ));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sreg_reg[0]_0 ),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(Q));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[34]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(rnd_o17_in));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized11
   (Q,
    \sreg_reg[44]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[44]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [44:0]latch;
  wire [43:0]sreg;
  wire \sreg_reg[44]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__5 
       (.I0(latch[44]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__6 
       (.I0(Q),
        .O(\sreg_reg[44]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__5 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__5 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__5 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__5 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__5 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__5 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__5 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__5 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__5 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__5 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__5 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__5 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__5 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__5 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__5 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__5 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__5 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__5 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__5 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__5 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__5 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__5 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__5 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__5 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__5 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__4 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__4 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__3 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__3 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__2 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__2 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__1 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__5 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__1 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__0 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__0 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(Q),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__5 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__5 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__5 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__5 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__5 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__5 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(Q));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[44]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized13
   (Q,
    \sreg_reg[46]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[46]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [46:0]latch;
  wire [45:0]sreg;
  wire \sreg_reg[46]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__6 
       (.I0(latch[46]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__7 
       (.I0(Q),
        .O(\sreg_reg[46]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__6 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__6 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__6 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__6 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__6 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__6 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__6 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__6 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__6 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__6 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__6 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__6 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__6 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__6 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__6 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__6 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__6 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__6 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__6 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__6 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__6 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__6 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__6 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__6 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__6 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__5 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__5 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__4 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__4 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__3 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__3 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__2 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__6 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__2 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__1 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__1 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__0 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__0 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(Q),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__6 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__6 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__6 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__6 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__6 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__6 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(Q));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[46]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized15
   (Q,
    \sync_reg[1]_0 ,
    \sreg_reg[48]_0 ,
    \sync_reg[0]_0 ,
    \sample_sreg[2]_i_2 ,
    \sample_sreg[2]_i_2_0 ,
    \sample_sreg[2]_i_2_1 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sync_reg[1]_0 ;
  output \sreg_reg[48]_0 ;
  input \sync_reg[0]_0 ;
  input [0:0]\sample_sreg[2]_i_2 ;
  input [0:0]\sample_sreg[2]_i_2_0 ;
  input [0:0]\sample_sreg[2]_i_2_1 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [48:0]latch;
  wire rnd_o10_in;
  wire [0:0]\sample_sreg[2]_i_2 ;
  wire [0:0]\sample_sreg[2]_i_2_0 ;
  wire [0:0]\sample_sreg[2]_i_2_1 ;
  wire [47:0]sreg;
  wire \sreg_reg[48]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire \sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__7 
       (.I0(latch[48]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__8 
       (.I0(Q),
        .O(\sreg_reg[48]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__7 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__7 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__7 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__7 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__7 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__7 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__7 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__7 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__7 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__7 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__7 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__7 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__7 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__7 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__7 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__7 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__7 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__7 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__7 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__7 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__7 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__7 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__7 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__7 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__7 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__6 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__6 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__5 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__5 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__4 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__4 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__3 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__7 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__3 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__2 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__2 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__1 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__1 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__0 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__0 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(Q),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__7 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__7 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__7 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__7 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__7 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__7 
       (.I0(latch[8]),
        .O(inv_out_9));
  LUT4 #(
    .INIT(16'h6996)) 
    \sample_sreg[2]_i_6 
       (.I0(rnd_o10_in),
        .I1(\sample_sreg[2]_i_2 ),
        .I2(\sample_sreg[2]_i_2_0 ),
        .I3(\sample_sreg[2]_i_2_1 ),
        .O(\sync_reg[1]_0 ));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(Q));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[48]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(rnd_o10_in));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized17
   (Q,
    \sreg_reg[50]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[50]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [50:0]latch;
  wire [49:0]sreg;
  wire \sreg_reg[50]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__8 
       (.I0(latch[50]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__9 
       (.I0(Q),
        .O(\sreg_reg[50]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__8 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__8 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__8 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__8 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__8 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__8 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__8 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__8 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__8 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__8 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__8 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__8 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__8 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__8 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__8 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__8 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__8 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__8 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__8 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__8 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__8 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__8 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__8 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__8 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__8 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__7 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__7 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__6 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__6 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__5 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__5 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__4 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__8 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__4 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__3 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__3 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__2 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__2 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__1 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__1 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__0 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__0 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__8 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(Q),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__8 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__8 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__8 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__8 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__8 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[49]),
        .Q(Q));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[50]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized19
   (Q,
    \sreg_reg[52]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    \sreg_reg[0]_0 );
  output [0:0]Q;
  output \sreg_reg[52]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]\sreg_reg[0]_0 ;

  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_51;
  wire inv_out_52;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [52:0]latch;
  wire [51:0]sreg;
  wire [0:0]\sreg_reg[0]_0 ;
  wire \sreg_reg[52]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__9 
       (.I0(latch[52]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__10 
       (.I0(Q),
        .O(\sreg_reg[52]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__9 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__9 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__9 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__9 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__9 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__9 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__9 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__9 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__9 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__9 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__9 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__9 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__9 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__9 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__9 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__9 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__9 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__9 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__9 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__9 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__9 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__9 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__9 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__9 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__9 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__8 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__8 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__7 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__7 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__6 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__6 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__5 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__9 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__5 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__4 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__4 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__3 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__3 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__2 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__2 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__1 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__1 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1__0 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__9 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(sreg[50]),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1__0 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[51].latch_reg[51] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_51),
        .G(sreg[51]),
        .GE(1'b1),
        .Q(latch[51]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[51].latch_reg[51]_i_1 
       (.I0(latch[50]),
        .O(inv_out_51));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[52].latch_reg[52] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_52),
        .G(Q),
        .GE(1'b1),
        .Q(latch[52]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[52].latch_reg[52]_i_1 
       (.I0(latch[51]),
        .O(inv_out_52));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__9 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__9 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__9 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__9 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__9 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sreg_reg[0]_0 ),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[49]),
        .Q(sreg[50]));
  FDCE \sreg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[50]),
        .Q(sreg[51]));
  FDCE \sreg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[51]),
        .Q(Q));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[52]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized21
   (Q,
    \sreg_reg[54]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[54]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_51;
  wire inv_out_52;
  wire inv_out_53;
  wire inv_out_54;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [54:0]latch;
  wire [53:0]sreg;
  wire \sreg_reg[54]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__10 
       (.I0(latch[54]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__11 
       (.I0(Q),
        .O(\sreg_reg[54]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__10 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__10 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__10 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__10 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__10 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__10 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__10 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__10 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__10 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__10 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__10 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__10 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__10 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__10 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__10 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__10 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__10 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__10 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__10 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__10 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__10 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__10 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__10 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__10 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__10 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__9 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__9 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__8 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__8 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__7 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__7 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__6 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__10 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__6 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__5 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__5 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__4 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__4 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__3 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__3 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__2 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__2 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1__1 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__10 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(sreg[50]),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1__1 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[51].latch_reg[51] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_51),
        .G(sreg[51]),
        .GE(1'b1),
        .Q(latch[51]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[51].latch_reg[51]_i_1__0 
       (.I0(latch[50]),
        .O(inv_out_51));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[52].latch_reg[52] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_52),
        .G(sreg[52]),
        .GE(1'b1),
        .Q(latch[52]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[52].latch_reg[52]_i_1__0 
       (.I0(latch[51]),
        .O(inv_out_52));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[53].latch_reg[53] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_53),
        .G(sreg[53]),
        .GE(1'b1),
        .Q(latch[53]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[53].latch_reg[53]_i_1 
       (.I0(latch[52]),
        .O(inv_out_53));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[54].latch_reg[54] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_54),
        .G(Q),
        .GE(1'b1),
        .Q(latch[54]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[54].latch_reg[54]_i_1 
       (.I0(latch[53]),
        .O(inv_out_54));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__10 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__10 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__10 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__10 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__10 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[49]),
        .Q(sreg[50]));
  FDCE \sreg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[50]),
        .Q(sreg[51]));
  FDCE \sreg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[51]),
        .Q(sreg[52]));
  FDCE \sreg_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[52]),
        .Q(sreg[53]));
  FDCE \sreg_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[53]),
        .Q(Q));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[54]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized23
   (Q,
    \sync_reg[1]_0 ,
    \sreg_reg[56]_0 ,
    \sync_reg[0]_0 ,
    \sample_sreg[2]_i_2 ,
    \sample_sreg[2]_i_2_0 ,
    \sample_sreg[2]_i_2_1 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sync_reg[1]_0 ;
  output \sreg_reg[56]_0 ;
  input \sync_reg[0]_0 ;
  input [0:0]\sample_sreg[2]_i_2 ;
  input [0:0]\sample_sreg[2]_i_2_0 ;
  input [0:0]\sample_sreg[2]_i_2_1 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_51;
  wire inv_out_52;
  wire inv_out_53;
  wire inv_out_54;
  wire inv_out_55;
  wire inv_out_56;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [56:0]latch;
  wire rnd_o6_in;
  wire [0:0]\sample_sreg[2]_i_2 ;
  wire [0:0]\sample_sreg[2]_i_2_0 ;
  wire [0:0]\sample_sreg[2]_i_2_1 ;
  wire [55:0]sreg;
  wire \sreg_reg[56]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire \sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__11 
       (.I0(latch[56]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__12 
       (.I0(Q),
        .O(\sreg_reg[56]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__11 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__11 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__11 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__11 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__11 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__11 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__11 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__11 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__11 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__11 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__11 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__11 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__11 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__11 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__11 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__11 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__11 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__11 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__11 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__11 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__11 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__11 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__11 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__11 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__11 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__10 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__10 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__9 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__9 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__8 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__8 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__7 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__11 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__7 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__6 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__6 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__5 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__5 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__4 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__4 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__3 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__3 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1__2 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__11 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(sreg[50]),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1__2 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[51].latch_reg[51] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_51),
        .G(sreg[51]),
        .GE(1'b1),
        .Q(latch[51]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[51].latch_reg[51]_i_1__1 
       (.I0(latch[50]),
        .O(inv_out_51));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[52].latch_reg[52] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_52),
        .G(sreg[52]),
        .GE(1'b1),
        .Q(latch[52]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[52].latch_reg[52]_i_1__1 
       (.I0(latch[51]),
        .O(inv_out_52));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[53].latch_reg[53] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_53),
        .G(sreg[53]),
        .GE(1'b1),
        .Q(latch[53]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[53].latch_reg[53]_i_1__0 
       (.I0(latch[52]),
        .O(inv_out_53));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[54].latch_reg[54] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_54),
        .G(sreg[54]),
        .GE(1'b1),
        .Q(latch[54]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[54].latch_reg[54]_i_1__0 
       (.I0(latch[53]),
        .O(inv_out_54));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[55].latch_reg[55] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_55),
        .G(sreg[55]),
        .GE(1'b1),
        .Q(latch[55]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[55].latch_reg[55]_i_1 
       (.I0(latch[54]),
        .O(inv_out_55));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[56].latch_reg[56] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_56),
        .G(Q),
        .GE(1'b1),
        .Q(latch[56]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[56].latch_reg[56]_i_1 
       (.I0(latch[55]),
        .O(inv_out_56));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__11 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__11 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__11 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__11 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__11 
       (.I0(latch[8]),
        .O(inv_out_9));
  LUT4 #(
    .INIT(16'h6996)) 
    \sample_sreg[2]_i_7 
       (.I0(rnd_o6_in),
        .I1(\sample_sreg[2]_i_2 ),
        .I2(\sample_sreg[2]_i_2_0 ),
        .I3(\sample_sreg[2]_i_2_1 ),
        .O(\sync_reg[1]_0 ));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[49]),
        .Q(sreg[50]));
  FDCE \sreg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[50]),
        .Q(sreg[51]));
  FDCE \sreg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[51]),
        .Q(sreg[52]));
  FDCE \sreg_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[52]),
        .Q(sreg[53]));
  FDCE \sreg_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[53]),
        .Q(sreg[54]));
  FDCE \sreg_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[54]),
        .Q(sreg[55]));
  FDCE \sreg_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[55]),
        .Q(Q));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[56]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(rnd_o6_in));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized25
   (Q,
    \sreg_reg[58]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[58]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_51;
  wire inv_out_52;
  wire inv_out_53;
  wire inv_out_54;
  wire inv_out_55;
  wire inv_out_56;
  wire inv_out_57;
  wire inv_out_58;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [58:0]latch;
  wire [57:0]sreg;
  wire \sreg_reg[58]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__12 
       (.I0(latch[58]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__13 
       (.I0(Q),
        .O(\sreg_reg[58]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__12 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__12 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__12 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__12 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__12 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__12 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__12 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__12 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__12 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__12 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__12 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__12 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__12 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__12 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__12 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__12 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__12 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__12 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__12 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__12 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__12 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__12 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__12 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__12 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__12 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__11 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__11 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__10 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__10 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__9 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__9 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__8 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__12 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__8 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__7 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__7 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__6 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__6 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__5 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__5 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__4 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__4 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1__3 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__12 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(sreg[50]),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1__3 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[51].latch_reg[51] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_51),
        .G(sreg[51]),
        .GE(1'b1),
        .Q(latch[51]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[51].latch_reg[51]_i_1__2 
       (.I0(latch[50]),
        .O(inv_out_51));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[52].latch_reg[52] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_52),
        .G(sreg[52]),
        .GE(1'b1),
        .Q(latch[52]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[52].latch_reg[52]_i_1__2 
       (.I0(latch[51]),
        .O(inv_out_52));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[53].latch_reg[53] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_53),
        .G(sreg[53]),
        .GE(1'b1),
        .Q(latch[53]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[53].latch_reg[53]_i_1__1 
       (.I0(latch[52]),
        .O(inv_out_53));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[54].latch_reg[54] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_54),
        .G(sreg[54]),
        .GE(1'b1),
        .Q(latch[54]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[54].latch_reg[54]_i_1__1 
       (.I0(latch[53]),
        .O(inv_out_54));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[55].latch_reg[55] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_55),
        .G(sreg[55]),
        .GE(1'b1),
        .Q(latch[55]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[55].latch_reg[55]_i_1__0 
       (.I0(latch[54]),
        .O(inv_out_55));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[56].latch_reg[56] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_56),
        .G(sreg[56]),
        .GE(1'b1),
        .Q(latch[56]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[56].latch_reg[56]_i_1__0 
       (.I0(latch[55]),
        .O(inv_out_56));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[57].latch_reg[57] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_57),
        .G(sreg[57]),
        .GE(1'b1),
        .Q(latch[57]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[57].latch_reg[57]_i_1 
       (.I0(latch[56]),
        .O(inv_out_57));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[58].latch_reg[58] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_58),
        .G(Q),
        .GE(1'b1),
        .Q(latch[58]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[58].latch_reg[58]_i_1 
       (.I0(latch[57]),
        .O(inv_out_58));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__12 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__12 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__12 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__12 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__12 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[49]),
        .Q(sreg[50]));
  FDCE \sreg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[50]),
        .Q(sreg[51]));
  FDCE \sreg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[51]),
        .Q(sreg[52]));
  FDCE \sreg_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[52]),
        .Q(sreg[53]));
  FDCE \sreg_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[53]),
        .Q(sreg[54]));
  FDCE \sreg_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[54]),
        .Q(sreg[55]));
  FDCE \sreg_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[55]),
        .Q(sreg[56]));
  FDCE \sreg_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[56]),
        .Q(sreg[57]));
  FDCE \sreg_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[57]),
        .Q(Q));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[58]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized27
   (Q,
    \sync_reg[1]_0 ,
    \sreg_reg[60]_0 ,
    \sync_reg[0]_0 ,
    \sample_sreg[2]_i_2 ,
    \sample_sreg[2]_i_2_0 ,
    \sample_sreg[2]_i_2_1 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sync_reg[1]_0 ;
  output \sreg_reg[60]_0 ;
  input \sync_reg[0]_0 ;
  input [0:0]\sample_sreg[2]_i_2 ;
  input [0:0]\sample_sreg[2]_i_2_0 ;
  input [0:0]\sample_sreg[2]_i_2_1 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_51;
  wire inv_out_52;
  wire inv_out_53;
  wire inv_out_54;
  wire inv_out_55;
  wire inv_out_56;
  wire inv_out_57;
  wire inv_out_58;
  wire inv_out_59;
  wire inv_out_6;
  wire inv_out_60;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [60:0]latch;
  wire rnd_o4_in;
  wire [0:0]\sample_sreg[2]_i_2 ;
  wire [0:0]\sample_sreg[2]_i_2_0 ;
  wire [0:0]\sample_sreg[2]_i_2_1 ;
  wire [59:0]sreg;
  wire \sreg_reg[60]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire \sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__13 
       (.I0(latch[60]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__14 
       (.I0(Q),
        .O(\sreg_reg[60]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__13 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__13 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__13 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__13 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__13 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__13 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__13 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__13 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__13 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__13 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__13 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__13 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__13 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__13 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__13 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__13 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__13 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__13 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__13 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__13 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__13 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__13 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__13 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__13 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__13 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__12 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__12 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__11 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__11 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__10 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__10 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__9 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__13 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__9 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__8 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__8 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__7 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__7 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__6 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__6 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__5 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__5 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1__4 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__13 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(sreg[50]),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1__4 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[51].latch_reg[51] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_51),
        .G(sreg[51]),
        .GE(1'b1),
        .Q(latch[51]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[51].latch_reg[51]_i_1__3 
       (.I0(latch[50]),
        .O(inv_out_51));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[52].latch_reg[52] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_52),
        .G(sreg[52]),
        .GE(1'b1),
        .Q(latch[52]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[52].latch_reg[52]_i_1__3 
       (.I0(latch[51]),
        .O(inv_out_52));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[53].latch_reg[53] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_53),
        .G(sreg[53]),
        .GE(1'b1),
        .Q(latch[53]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[53].latch_reg[53]_i_1__2 
       (.I0(latch[52]),
        .O(inv_out_53));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[54].latch_reg[54] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_54),
        .G(sreg[54]),
        .GE(1'b1),
        .Q(latch[54]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[54].latch_reg[54]_i_1__2 
       (.I0(latch[53]),
        .O(inv_out_54));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[55].latch_reg[55] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_55),
        .G(sreg[55]),
        .GE(1'b1),
        .Q(latch[55]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[55].latch_reg[55]_i_1__1 
       (.I0(latch[54]),
        .O(inv_out_55));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[56].latch_reg[56] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_56),
        .G(sreg[56]),
        .GE(1'b1),
        .Q(latch[56]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[56].latch_reg[56]_i_1__1 
       (.I0(latch[55]),
        .O(inv_out_56));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[57].latch_reg[57] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_57),
        .G(sreg[57]),
        .GE(1'b1),
        .Q(latch[57]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[57].latch_reg[57]_i_1__0 
       (.I0(latch[56]),
        .O(inv_out_57));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[58].latch_reg[58] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_58),
        .G(sreg[58]),
        .GE(1'b1),
        .Q(latch[58]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[58].latch_reg[58]_i_1__0 
       (.I0(latch[57]),
        .O(inv_out_58));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[59].latch_reg[59] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_59),
        .G(sreg[59]),
        .GE(1'b1),
        .Q(latch[59]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[59].latch_reg[59]_i_1 
       (.I0(latch[58]),
        .O(inv_out_59));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__13 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[60].latch_reg[60] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_60),
        .G(Q),
        .GE(1'b1),
        .Q(latch[60]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[60].latch_reg[60]_i_1 
       (.I0(latch[59]),
        .O(inv_out_60));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__13 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__13 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__13 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__13 
       (.I0(latch[8]),
        .O(inv_out_9));
  LUT4 #(
    .INIT(16'h6996)) 
    \sample_sreg[2]_i_5 
       (.I0(rnd_o4_in),
        .I1(\sample_sreg[2]_i_2 ),
        .I2(\sample_sreg[2]_i_2_0 ),
        .I3(\sample_sreg[2]_i_2_1 ),
        .O(\sync_reg[1]_0 ));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[49]),
        .Q(sreg[50]));
  FDCE \sreg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[50]),
        .Q(sreg[51]));
  FDCE \sreg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[51]),
        .Q(sreg[52]));
  FDCE \sreg_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[52]),
        .Q(sreg[53]));
  FDCE \sreg_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[53]),
        .Q(sreg[54]));
  FDCE \sreg_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[54]),
        .Q(sreg[55]));
  FDCE \sreg_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[55]),
        .Q(sreg[56]));
  FDCE \sreg_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[56]),
        .Q(sreg[57]));
  FDCE \sreg_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[57]),
        .Q(sreg[58]));
  FDCE \sreg_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[58]),
        .Q(sreg[59]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[59]),
        .Q(Q));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[60]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(rnd_o4_in));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized29
   (Q,
    \sreg_reg[62]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[62]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_51;
  wire inv_out_52;
  wire inv_out_53;
  wire inv_out_54;
  wire inv_out_55;
  wire inv_out_56;
  wire inv_out_57;
  wire inv_out_58;
  wire inv_out_59;
  wire inv_out_6;
  wire inv_out_60;
  wire inv_out_61;
  wire inv_out_62;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [62:0]latch;
  wire [61:0]sreg;
  wire \sreg_reg[62]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__14 
       (.I0(latch[62]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__15 
       (.I0(Q),
        .O(\sreg_reg[62]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__14 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__14 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__14 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__14 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__14 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__14 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__14 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__14 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__14 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__14 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__14 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__14 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__14 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__14 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__14 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__14 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__14 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__14 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__14 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__14 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__14 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__14 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__14 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__14 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__14 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__13 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__13 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__12 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__12 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__11 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__11 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__10 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__14 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__10 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__9 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__9 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__8 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__8 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__7 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__7 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__6 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__6 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1__5 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__14 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(sreg[50]),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1__5 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[51].latch_reg[51] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_51),
        .G(sreg[51]),
        .GE(1'b1),
        .Q(latch[51]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[51].latch_reg[51]_i_1__4 
       (.I0(latch[50]),
        .O(inv_out_51));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[52].latch_reg[52] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_52),
        .G(sreg[52]),
        .GE(1'b1),
        .Q(latch[52]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[52].latch_reg[52]_i_1__4 
       (.I0(latch[51]),
        .O(inv_out_52));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[53].latch_reg[53] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_53),
        .G(sreg[53]),
        .GE(1'b1),
        .Q(latch[53]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[53].latch_reg[53]_i_1__3 
       (.I0(latch[52]),
        .O(inv_out_53));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[54].latch_reg[54] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_54),
        .G(sreg[54]),
        .GE(1'b1),
        .Q(latch[54]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[54].latch_reg[54]_i_1__3 
       (.I0(latch[53]),
        .O(inv_out_54));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[55].latch_reg[55] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_55),
        .G(sreg[55]),
        .GE(1'b1),
        .Q(latch[55]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[55].latch_reg[55]_i_1__2 
       (.I0(latch[54]),
        .O(inv_out_55));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[56].latch_reg[56] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_56),
        .G(sreg[56]),
        .GE(1'b1),
        .Q(latch[56]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[56].latch_reg[56]_i_1__2 
       (.I0(latch[55]),
        .O(inv_out_56));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[57].latch_reg[57] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_57),
        .G(sreg[57]),
        .GE(1'b1),
        .Q(latch[57]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[57].latch_reg[57]_i_1__1 
       (.I0(latch[56]),
        .O(inv_out_57));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[58].latch_reg[58] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_58),
        .G(sreg[58]),
        .GE(1'b1),
        .Q(latch[58]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[58].latch_reg[58]_i_1__1 
       (.I0(latch[57]),
        .O(inv_out_58));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[59].latch_reg[59] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_59),
        .G(sreg[59]),
        .GE(1'b1),
        .Q(latch[59]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[59].latch_reg[59]_i_1__0 
       (.I0(latch[58]),
        .O(inv_out_59));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__14 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[60].latch_reg[60] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_60),
        .G(sreg[60]),
        .GE(1'b1),
        .Q(latch[60]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[60].latch_reg[60]_i_1__0 
       (.I0(latch[59]),
        .O(inv_out_60));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[61].latch_reg[61] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_61),
        .G(sreg[61]),
        .GE(1'b1),
        .Q(latch[61]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[61].latch_reg[61]_i_1 
       (.I0(latch[60]),
        .O(inv_out_61));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[62].latch_reg[62] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_62),
        .G(Q),
        .GE(1'b1),
        .Q(latch[62]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[62].latch_reg[62]_i_1 
       (.I0(latch[61]),
        .O(inv_out_62));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__14 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__14 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__14 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__14 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[49]),
        .Q(sreg[50]));
  FDCE \sreg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[50]),
        .Q(sreg[51]));
  FDCE \sreg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[51]),
        .Q(sreg[52]));
  FDCE \sreg_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[52]),
        .Q(sreg[53]));
  FDCE \sreg_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[53]),
        .Q(sreg[54]));
  FDCE \sreg_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[54]),
        .Q(sreg[55]));
  FDCE \sreg_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[55]),
        .Q(sreg[56]));
  FDCE \sreg_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[56]),
        .Q(sreg[57]));
  FDCE \sreg_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[57]),
        .Q(sreg[58]));
  FDCE \sreg_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[58]),
        .Q(sreg[59]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[59]),
        .Q(sreg[60]));
  FDCE \sreg_reg[61] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[60]),
        .Q(sreg[61]));
  FDCE \sreg_reg[62] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[61]),
        .Q(Q));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[62]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized3
   (Q,
    \sreg_reg[36]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[36]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [36:0]latch;
  wire [35:0]sreg;
  wire \sreg_reg[36]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__1 
       (.I0(latch[36]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__2 
       (.I0(Q),
        .O(\sreg_reg[36]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__1 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__1 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__1 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__1 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__1 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__1 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__1 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__1 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__1 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__1 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__1 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__1 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__1 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__1 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__1 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__1 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__1 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__1 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__1 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__1 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__1 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__1 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__1 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__1 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__1 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__0 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__0 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(Q),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__1 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__1 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__1 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__1 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__1 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__1 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__1 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(Q));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[36]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized31
   (Q,
    \sreg_reg[64]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[64]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_51;
  wire inv_out_52;
  wire inv_out_53;
  wire inv_out_54;
  wire inv_out_55;
  wire inv_out_56;
  wire inv_out_57;
  wire inv_out_58;
  wire inv_out_59;
  wire inv_out_6;
  wire inv_out_60;
  wire inv_out_61;
  wire inv_out_62;
  wire inv_out_63;
  wire inv_out_64;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [64:0]latch;
  wire [63:0]sreg;
  wire \sreg_reg[64]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__15 
       (.I0(latch[64]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__16 
       (.I0(Q),
        .O(\sreg_reg[64]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__15 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__15 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__15 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__15 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__15 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__15 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__15 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__15 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__15 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__15 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__15 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__15 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__15 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__15 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__15 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__15 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__15 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__15 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__15 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__15 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__15 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__15 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__15 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__15 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__15 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__14 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__14 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__13 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__13 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__12 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__12 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__11 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__15 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__11 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__10 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__10 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__9 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__9 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__8 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__8 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__7 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__7 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1__6 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__15 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(sreg[50]),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1__6 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[51].latch_reg[51] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_51),
        .G(sreg[51]),
        .GE(1'b1),
        .Q(latch[51]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[51].latch_reg[51]_i_1__5 
       (.I0(latch[50]),
        .O(inv_out_51));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[52].latch_reg[52] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_52),
        .G(sreg[52]),
        .GE(1'b1),
        .Q(latch[52]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[52].latch_reg[52]_i_1__5 
       (.I0(latch[51]),
        .O(inv_out_52));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[53].latch_reg[53] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_53),
        .G(sreg[53]),
        .GE(1'b1),
        .Q(latch[53]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[53].latch_reg[53]_i_1__4 
       (.I0(latch[52]),
        .O(inv_out_53));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[54].latch_reg[54] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_54),
        .G(sreg[54]),
        .GE(1'b1),
        .Q(latch[54]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[54].latch_reg[54]_i_1__4 
       (.I0(latch[53]),
        .O(inv_out_54));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[55].latch_reg[55] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_55),
        .G(sreg[55]),
        .GE(1'b1),
        .Q(latch[55]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[55].latch_reg[55]_i_1__3 
       (.I0(latch[54]),
        .O(inv_out_55));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[56].latch_reg[56] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_56),
        .G(sreg[56]),
        .GE(1'b1),
        .Q(latch[56]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[56].latch_reg[56]_i_1__3 
       (.I0(latch[55]),
        .O(inv_out_56));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[57].latch_reg[57] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_57),
        .G(sreg[57]),
        .GE(1'b1),
        .Q(latch[57]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[57].latch_reg[57]_i_1__2 
       (.I0(latch[56]),
        .O(inv_out_57));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[58].latch_reg[58] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_58),
        .G(sreg[58]),
        .GE(1'b1),
        .Q(latch[58]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[58].latch_reg[58]_i_1__2 
       (.I0(latch[57]),
        .O(inv_out_58));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[59].latch_reg[59] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_59),
        .G(sreg[59]),
        .GE(1'b1),
        .Q(latch[59]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[59].latch_reg[59]_i_1__1 
       (.I0(latch[58]),
        .O(inv_out_59));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__15 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[60].latch_reg[60] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_60),
        .G(sreg[60]),
        .GE(1'b1),
        .Q(latch[60]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[60].latch_reg[60]_i_1__1 
       (.I0(latch[59]),
        .O(inv_out_60));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[61].latch_reg[61] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_61),
        .G(sreg[61]),
        .GE(1'b1),
        .Q(latch[61]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[61].latch_reg[61]_i_1__0 
       (.I0(latch[60]),
        .O(inv_out_61));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[62].latch_reg[62] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_62),
        .G(sreg[62]),
        .GE(1'b1),
        .Q(latch[62]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[62].latch_reg[62]_i_1__0 
       (.I0(latch[61]),
        .O(inv_out_62));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[63].latch_reg[63] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_63),
        .G(sreg[63]),
        .GE(1'b1),
        .Q(latch[63]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[63].latch_reg[63]_i_1 
       (.I0(latch[62]),
        .O(inv_out_63));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[64].latch_reg[64] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_64),
        .G(Q),
        .GE(1'b1),
        .Q(latch[64]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[64].latch_reg[64]_i_1 
       (.I0(latch[63]),
        .O(inv_out_64));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__15 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__15 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__15 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__15 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[49]),
        .Q(sreg[50]));
  FDCE \sreg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[50]),
        .Q(sreg[51]));
  FDCE \sreg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[51]),
        .Q(sreg[52]));
  FDCE \sreg_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[52]),
        .Q(sreg[53]));
  FDCE \sreg_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[53]),
        .Q(sreg[54]));
  FDCE \sreg_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[54]),
        .Q(sreg[55]));
  FDCE \sreg_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[55]),
        .Q(sreg[56]));
  FDCE \sreg_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[56]),
        .Q(sreg[57]));
  FDCE \sreg_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[57]),
        .Q(sreg[58]));
  FDCE \sreg_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[58]),
        .Q(sreg[59]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[59]),
        .Q(sreg[60]));
  FDCE \sreg_reg[61] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[60]),
        .Q(sreg[61]));
  FDCE \sreg_reg[62] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[61]),
        .Q(sreg[62]));
  FDCE \sreg_reg[63] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[62]),
        .Q(sreg[63]));
  FDCE \sreg_reg[64] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[63]),
        .Q(Q));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[64]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized33
   (Q,
    \sreg_reg[66]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[66]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_51;
  wire inv_out_52;
  wire inv_out_53;
  wire inv_out_54;
  wire inv_out_55;
  wire inv_out_56;
  wire inv_out_57;
  wire inv_out_58;
  wire inv_out_59;
  wire inv_out_6;
  wire inv_out_60;
  wire inv_out_61;
  wire inv_out_62;
  wire inv_out_63;
  wire inv_out_64;
  wire inv_out_65;
  wire inv_out_66;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [66:0]latch;
  wire [65:0]sreg;
  wire \sreg_reg[66]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__16 
       (.I0(latch[66]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__17 
       (.I0(Q),
        .O(\sreg_reg[66]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__16 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__16 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__16 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__16 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__16 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__16 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__16 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__16 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__16 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__16 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__16 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__16 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__16 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__16 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__16 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__16 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__16 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__16 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__16 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__16 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__16 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__16 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__16 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__16 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__16 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__15 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__15 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__14 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__14 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__13 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__13 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__12 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__16 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__12 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__11 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__11 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__10 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__10 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__9 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__9 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__8 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__8 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1__7 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__16 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(sreg[50]),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1__7 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[51].latch_reg[51] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_51),
        .G(sreg[51]),
        .GE(1'b1),
        .Q(latch[51]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[51].latch_reg[51]_i_1__6 
       (.I0(latch[50]),
        .O(inv_out_51));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[52].latch_reg[52] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_52),
        .G(sreg[52]),
        .GE(1'b1),
        .Q(latch[52]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[52].latch_reg[52]_i_1__6 
       (.I0(latch[51]),
        .O(inv_out_52));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[53].latch_reg[53] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_53),
        .G(sreg[53]),
        .GE(1'b1),
        .Q(latch[53]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[53].latch_reg[53]_i_1__5 
       (.I0(latch[52]),
        .O(inv_out_53));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[54].latch_reg[54] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_54),
        .G(sreg[54]),
        .GE(1'b1),
        .Q(latch[54]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[54].latch_reg[54]_i_1__5 
       (.I0(latch[53]),
        .O(inv_out_54));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[55].latch_reg[55] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_55),
        .G(sreg[55]),
        .GE(1'b1),
        .Q(latch[55]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[55].latch_reg[55]_i_1__4 
       (.I0(latch[54]),
        .O(inv_out_55));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[56].latch_reg[56] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_56),
        .G(sreg[56]),
        .GE(1'b1),
        .Q(latch[56]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[56].latch_reg[56]_i_1__4 
       (.I0(latch[55]),
        .O(inv_out_56));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[57].latch_reg[57] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_57),
        .G(sreg[57]),
        .GE(1'b1),
        .Q(latch[57]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[57].latch_reg[57]_i_1__3 
       (.I0(latch[56]),
        .O(inv_out_57));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[58].latch_reg[58] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_58),
        .G(sreg[58]),
        .GE(1'b1),
        .Q(latch[58]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[58].latch_reg[58]_i_1__3 
       (.I0(latch[57]),
        .O(inv_out_58));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[59].latch_reg[59] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_59),
        .G(sreg[59]),
        .GE(1'b1),
        .Q(latch[59]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[59].latch_reg[59]_i_1__2 
       (.I0(latch[58]),
        .O(inv_out_59));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__16 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[60].latch_reg[60] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_60),
        .G(sreg[60]),
        .GE(1'b1),
        .Q(latch[60]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[60].latch_reg[60]_i_1__2 
       (.I0(latch[59]),
        .O(inv_out_60));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[61].latch_reg[61] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_61),
        .G(sreg[61]),
        .GE(1'b1),
        .Q(latch[61]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[61].latch_reg[61]_i_1__1 
       (.I0(latch[60]),
        .O(inv_out_61));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[62].latch_reg[62] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_62),
        .G(sreg[62]),
        .GE(1'b1),
        .Q(latch[62]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[62].latch_reg[62]_i_1__1 
       (.I0(latch[61]),
        .O(inv_out_62));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[63].latch_reg[63] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_63),
        .G(sreg[63]),
        .GE(1'b1),
        .Q(latch[63]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[63].latch_reg[63]_i_1__0 
       (.I0(latch[62]),
        .O(inv_out_63));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[64].latch_reg[64] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_64),
        .G(sreg[64]),
        .GE(1'b1),
        .Q(latch[64]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[64].latch_reg[64]_i_1__0 
       (.I0(latch[63]),
        .O(inv_out_64));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[65].latch_reg[65] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_65),
        .G(sreg[65]),
        .GE(1'b1),
        .Q(latch[65]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[65].latch_reg[65]_i_1 
       (.I0(latch[64]),
        .O(inv_out_65));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[66].latch_reg[66] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_66),
        .G(Q),
        .GE(1'b1),
        .Q(latch[66]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[66].latch_reg[66]_i_1 
       (.I0(latch[65]),
        .O(inv_out_66));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__16 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__16 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__16 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__16 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[49]),
        .Q(sreg[50]));
  FDCE \sreg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[50]),
        .Q(sreg[51]));
  FDCE \sreg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[51]),
        .Q(sreg[52]));
  FDCE \sreg_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[52]),
        .Q(sreg[53]));
  FDCE \sreg_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[53]),
        .Q(sreg[54]));
  FDCE \sreg_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[54]),
        .Q(sreg[55]));
  FDCE \sreg_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[55]),
        .Q(sreg[56]));
  FDCE \sreg_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[56]),
        .Q(sreg[57]));
  FDCE \sreg_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[57]),
        .Q(sreg[58]));
  FDCE \sreg_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[58]),
        .Q(sreg[59]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[59]),
        .Q(sreg[60]));
  FDCE \sreg_reg[61] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[60]),
        .Q(sreg[61]));
  FDCE \sreg_reg[62] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[61]),
        .Q(sreg[62]));
  FDCE \sreg_reg[63] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[62]),
        .Q(sreg[63]));
  FDCE \sreg_reg[64] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[63]),
        .Q(sreg[64]));
  FDCE \sreg_reg[65] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[64]),
        .Q(sreg[65]));
  FDCE \sreg_reg[66] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[65]),
        .Q(Q));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[66]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized35
   (Q,
    \sync_reg[1]_0 ,
    \sreg_reg[68]_0 ,
    \sync_reg[0]_0 ,
    \sample_sreg[2]_i_2 ,
    \sample_sreg[2]_i_2_0 ,
    \sample_sreg[2]_i_2_1 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sync_reg[1]_0 ;
  output \sreg_reg[68]_0 ;
  input \sync_reg[0]_0 ;
  input [0:0]\sample_sreg[2]_i_2 ;
  input [0:0]\sample_sreg[2]_i_2_0 ;
  input [0:0]\sample_sreg[2]_i_2_1 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_51;
  wire inv_out_52;
  wire inv_out_53;
  wire inv_out_54;
  wire inv_out_55;
  wire inv_out_56;
  wire inv_out_57;
  wire inv_out_58;
  wire inv_out_59;
  wire inv_out_6;
  wire inv_out_60;
  wire inv_out_61;
  wire inv_out_62;
  wire inv_out_63;
  wire inv_out_64;
  wire inv_out_65;
  wire inv_out_66;
  wire inv_out_67;
  wire inv_out_68;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [68:0]latch;
  wire rnd_o0_in;
  wire [0:0]\sample_sreg[2]_i_2 ;
  wire [0:0]\sample_sreg[2]_i_2_0 ;
  wire [0:0]\sample_sreg[2]_i_2_1 ;
  wire [67:0]sreg;
  wire \sreg_reg[68]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire \sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__17 
       (.I0(latch[68]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__18 
       (.I0(Q),
        .O(\sreg_reg[68]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__17 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__17 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__17 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__17 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__17 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__17 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__17 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__17 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__17 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__17 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__17 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__17 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__17 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__17 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__17 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__17 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__17 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__17 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__17 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__17 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__17 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__17 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__17 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__17 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__17 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__16 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__16 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__15 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__15 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__14 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__14 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__13 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__17 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__13 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__12 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__12 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__11 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__11 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__10 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__10 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__9 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__9 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1__8 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__17 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(sreg[50]),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1__8 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[51].latch_reg[51] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_51),
        .G(sreg[51]),
        .GE(1'b1),
        .Q(latch[51]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[51].latch_reg[51]_i_1__7 
       (.I0(latch[50]),
        .O(inv_out_51));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[52].latch_reg[52] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_52),
        .G(sreg[52]),
        .GE(1'b1),
        .Q(latch[52]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[52].latch_reg[52]_i_1__7 
       (.I0(latch[51]),
        .O(inv_out_52));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[53].latch_reg[53] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_53),
        .G(sreg[53]),
        .GE(1'b1),
        .Q(latch[53]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[53].latch_reg[53]_i_1__6 
       (.I0(latch[52]),
        .O(inv_out_53));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[54].latch_reg[54] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_54),
        .G(sreg[54]),
        .GE(1'b1),
        .Q(latch[54]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[54].latch_reg[54]_i_1__6 
       (.I0(latch[53]),
        .O(inv_out_54));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[55].latch_reg[55] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_55),
        .G(sreg[55]),
        .GE(1'b1),
        .Q(latch[55]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[55].latch_reg[55]_i_1__5 
       (.I0(latch[54]),
        .O(inv_out_55));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[56].latch_reg[56] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_56),
        .G(sreg[56]),
        .GE(1'b1),
        .Q(latch[56]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[56].latch_reg[56]_i_1__5 
       (.I0(latch[55]),
        .O(inv_out_56));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[57].latch_reg[57] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_57),
        .G(sreg[57]),
        .GE(1'b1),
        .Q(latch[57]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[57].latch_reg[57]_i_1__4 
       (.I0(latch[56]),
        .O(inv_out_57));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[58].latch_reg[58] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_58),
        .G(sreg[58]),
        .GE(1'b1),
        .Q(latch[58]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[58].latch_reg[58]_i_1__4 
       (.I0(latch[57]),
        .O(inv_out_58));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[59].latch_reg[59] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_59),
        .G(sreg[59]),
        .GE(1'b1),
        .Q(latch[59]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[59].latch_reg[59]_i_1__3 
       (.I0(latch[58]),
        .O(inv_out_59));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__17 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[60].latch_reg[60] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_60),
        .G(sreg[60]),
        .GE(1'b1),
        .Q(latch[60]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[60].latch_reg[60]_i_1__3 
       (.I0(latch[59]),
        .O(inv_out_60));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[61].latch_reg[61] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_61),
        .G(sreg[61]),
        .GE(1'b1),
        .Q(latch[61]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[61].latch_reg[61]_i_1__2 
       (.I0(latch[60]),
        .O(inv_out_61));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[62].latch_reg[62] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_62),
        .G(sreg[62]),
        .GE(1'b1),
        .Q(latch[62]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[62].latch_reg[62]_i_1__2 
       (.I0(latch[61]),
        .O(inv_out_62));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[63].latch_reg[63] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_63),
        .G(sreg[63]),
        .GE(1'b1),
        .Q(latch[63]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[63].latch_reg[63]_i_1__1 
       (.I0(latch[62]),
        .O(inv_out_63));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[64].latch_reg[64] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_64),
        .G(sreg[64]),
        .GE(1'b1),
        .Q(latch[64]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[64].latch_reg[64]_i_1__1 
       (.I0(latch[63]),
        .O(inv_out_64));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[65].latch_reg[65] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_65),
        .G(sreg[65]),
        .GE(1'b1),
        .Q(latch[65]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[65].latch_reg[65]_i_1__0 
       (.I0(latch[64]),
        .O(inv_out_65));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[66].latch_reg[66] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_66),
        .G(sreg[66]),
        .GE(1'b1),
        .Q(latch[66]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[66].latch_reg[66]_i_1__0 
       (.I0(latch[65]),
        .O(inv_out_66));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[67].latch_reg[67] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_67),
        .G(sreg[67]),
        .GE(1'b1),
        .Q(latch[67]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[67].latch_reg[67]_i_1 
       (.I0(latch[66]),
        .O(inv_out_67));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[68].latch_reg[68] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_68),
        .G(Q),
        .GE(1'b1),
        .Q(latch[68]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[68].latch_reg[68]_i_1 
       (.I0(latch[67]),
        .O(inv_out_68));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__17 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__17 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__17 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__17 
       (.I0(latch[8]),
        .O(inv_out_9));
  LUT4 #(
    .INIT(16'h6996)) 
    \sample_sreg[2]_i_4 
       (.I0(rnd_o0_in),
        .I1(\sample_sreg[2]_i_2 ),
        .I2(\sample_sreg[2]_i_2_0 ),
        .I3(\sample_sreg[2]_i_2_1 ),
        .O(\sync_reg[1]_0 ));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[49]),
        .Q(sreg[50]));
  FDCE \sreg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[50]),
        .Q(sreg[51]));
  FDCE \sreg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[51]),
        .Q(sreg[52]));
  FDCE \sreg_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[52]),
        .Q(sreg[53]));
  FDCE \sreg_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[53]),
        .Q(sreg[54]));
  FDCE \sreg_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[54]),
        .Q(sreg[55]));
  FDCE \sreg_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[55]),
        .Q(sreg[56]));
  FDCE \sreg_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[56]),
        .Q(sreg[57]));
  FDCE \sreg_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[57]),
        .Q(sreg[58]));
  FDCE \sreg_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[58]),
        .Q(sreg[59]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[59]),
        .Q(sreg[60]));
  FDCE \sreg_reg[61] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[60]),
        .Q(sreg[61]));
  FDCE \sreg_reg[62] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[61]),
        .Q(sreg[62]));
  FDCE \sreg_reg[63] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[62]),
        .Q(sreg[63]));
  FDCE \sreg_reg[64] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[63]),
        .Q(sreg[64]));
  FDCE \sreg_reg[65] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[64]),
        .Q(sreg[65]));
  FDCE \sreg_reg[66] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[65]),
        .Q(sreg[66]));
  FDCE \sreg_reg[67] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[66]),
        .Q(sreg[67]));
  FDCE \sreg_reg[68] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[67]),
        .Q(Q));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[68]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(rnd_o0_in));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized37
   (reset_n_0,
    Q,
    \sync_reg[0]_0 ,
    reset_n,
    clk,
    D);
  output reset_n_0;
  output [0:0]Q;
  input \sync_reg[0]_0 ;
  input reset_n;
  input clk;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_43;
  wire inv_out_44;
  wire inv_out_45;
  wire inv_out_46;
  wire inv_out_47;
  wire inv_out_48;
  wire inv_out_49;
  wire inv_out_5;
  wire inv_out_50;
  wire inv_out_51;
  wire inv_out_52;
  wire inv_out_53;
  wire inv_out_54;
  wire inv_out_55;
  wire inv_out_56;
  wire inv_out_57;
  wire inv_out_58;
  wire inv_out_59;
  wire inv_out_6;
  wire inv_out_60;
  wire inv_out_61;
  wire inv_out_62;
  wire inv_out_63;
  wire inv_out_64;
  wire inv_out_65;
  wire inv_out_66;
  wire inv_out_67;
  wire inv_out_68;
  wire inv_out_69;
  wire inv_out_7;
  wire inv_out_70;
  wire inv_out_8;
  wire inv_out_9;
  wire [70:0]latch;
  wire reset_n;
  wire reset_n_0;
  wire [69:0]sreg;
  wire \sreg_reg_n_0_[70] ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg_n_0_[0] ;

  LUT1 #(
    .INIT(2'h1)) 
    bram_inst_i_1
       (.I0(reset_n),
        .O(reset_n_0));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__18 
       (.I0(latch[70]),
        .O(inv_out_0));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__18 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__18 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__18 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__18 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__18 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__18 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__18 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__18 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__18 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__18 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__18 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__18 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__18 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__18 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__18 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__18 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__18 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__18 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__18 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__18 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__18 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__18 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__18 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__18 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__18 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__17 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__17 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__16 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__16 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__15 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__15 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__14 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__18 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__14 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1__13 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(sreg[42]),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1__13 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[43].latch_reg[43] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_43),
        .G(sreg[43]),
        .GE(1'b1),
        .Q(latch[43]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[43].latch_reg[43]_i_1__12 
       (.I0(latch[42]),
        .O(inv_out_43));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[44].latch_reg[44] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_44),
        .G(sreg[44]),
        .GE(1'b1),
        .Q(latch[44]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[44].latch_reg[44]_i_1__12 
       (.I0(latch[43]),
        .O(inv_out_44));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[45].latch_reg[45] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_45),
        .G(sreg[45]),
        .GE(1'b1),
        .Q(latch[45]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[45].latch_reg[45]_i_1__11 
       (.I0(latch[44]),
        .O(inv_out_45));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[46].latch_reg[46] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_46),
        .G(sreg[46]),
        .GE(1'b1),
        .Q(latch[46]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[46].latch_reg[46]_i_1__11 
       (.I0(latch[45]),
        .O(inv_out_46));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[47].latch_reg[47] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_47),
        .G(sreg[47]),
        .GE(1'b1),
        .Q(latch[47]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[47].latch_reg[47]_i_1__10 
       (.I0(latch[46]),
        .O(inv_out_47));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[48].latch_reg[48] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_48),
        .G(sreg[48]),
        .GE(1'b1),
        .Q(latch[48]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[48].latch_reg[48]_i_1__10 
       (.I0(latch[47]),
        .O(inv_out_48));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[49].latch_reg[49] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_49),
        .G(sreg[49]),
        .GE(1'b1),
        .Q(latch[49]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[49].latch_reg[49]_i_1__9 
       (.I0(latch[48]),
        .O(inv_out_49));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__18 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[50].latch_reg[50] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_50),
        .G(sreg[50]),
        .GE(1'b1),
        .Q(latch[50]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[50].latch_reg[50]_i_1__9 
       (.I0(latch[49]),
        .O(inv_out_50));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[51].latch_reg[51] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_51),
        .G(sreg[51]),
        .GE(1'b1),
        .Q(latch[51]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[51].latch_reg[51]_i_1__8 
       (.I0(latch[50]),
        .O(inv_out_51));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[52].latch_reg[52] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_52),
        .G(sreg[52]),
        .GE(1'b1),
        .Q(latch[52]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[52].latch_reg[52]_i_1__8 
       (.I0(latch[51]),
        .O(inv_out_52));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[53].latch_reg[53] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_53),
        .G(sreg[53]),
        .GE(1'b1),
        .Q(latch[53]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[53].latch_reg[53]_i_1__7 
       (.I0(latch[52]),
        .O(inv_out_53));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[54].latch_reg[54] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_54),
        .G(sreg[54]),
        .GE(1'b1),
        .Q(latch[54]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[54].latch_reg[54]_i_1__7 
       (.I0(latch[53]),
        .O(inv_out_54));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[55].latch_reg[55] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_55),
        .G(sreg[55]),
        .GE(1'b1),
        .Q(latch[55]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[55].latch_reg[55]_i_1__6 
       (.I0(latch[54]),
        .O(inv_out_55));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[56].latch_reg[56] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_56),
        .G(sreg[56]),
        .GE(1'b1),
        .Q(latch[56]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[56].latch_reg[56]_i_1__6 
       (.I0(latch[55]),
        .O(inv_out_56));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[57].latch_reg[57] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_57),
        .G(sreg[57]),
        .GE(1'b1),
        .Q(latch[57]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[57].latch_reg[57]_i_1__5 
       (.I0(latch[56]),
        .O(inv_out_57));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[58].latch_reg[58] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_58),
        .G(sreg[58]),
        .GE(1'b1),
        .Q(latch[58]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[58].latch_reg[58]_i_1__5 
       (.I0(latch[57]),
        .O(inv_out_58));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[59].latch_reg[59] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_59),
        .G(sreg[59]),
        .GE(1'b1),
        .Q(latch[59]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[59].latch_reg[59]_i_1__4 
       (.I0(latch[58]),
        .O(inv_out_59));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__18 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[60].latch_reg[60] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_60),
        .G(sreg[60]),
        .GE(1'b1),
        .Q(latch[60]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[60].latch_reg[60]_i_1__4 
       (.I0(latch[59]),
        .O(inv_out_60));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[61].latch_reg[61] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_61),
        .G(sreg[61]),
        .GE(1'b1),
        .Q(latch[61]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[61].latch_reg[61]_i_1__3 
       (.I0(latch[60]),
        .O(inv_out_61));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[62].latch_reg[62] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_62),
        .G(sreg[62]),
        .GE(1'b1),
        .Q(latch[62]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[62].latch_reg[62]_i_1__3 
       (.I0(latch[61]),
        .O(inv_out_62));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[63].latch_reg[63] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_63),
        .G(sreg[63]),
        .GE(1'b1),
        .Q(latch[63]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[63].latch_reg[63]_i_1__2 
       (.I0(latch[62]),
        .O(inv_out_63));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[64].latch_reg[64] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_64),
        .G(sreg[64]),
        .GE(1'b1),
        .Q(latch[64]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[64].latch_reg[64]_i_1__2 
       (.I0(latch[63]),
        .O(inv_out_64));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[65].latch_reg[65] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_65),
        .G(sreg[65]),
        .GE(1'b1),
        .Q(latch[65]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[65].latch_reg[65]_i_1__1 
       (.I0(latch[64]),
        .O(inv_out_65));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[66].latch_reg[66] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_66),
        .G(sreg[66]),
        .GE(1'b1),
        .Q(latch[66]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[66].latch_reg[66]_i_1__1 
       (.I0(latch[65]),
        .O(inv_out_66));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[67].latch_reg[67] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_67),
        .G(sreg[67]),
        .GE(1'b1),
        .Q(latch[67]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[67].latch_reg[67]_i_1__0 
       (.I0(latch[66]),
        .O(inv_out_67));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[68].latch_reg[68] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_68),
        .G(sreg[68]),
        .GE(1'b1),
        .Q(latch[68]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[68].latch_reg[68]_i_1__0 
       (.I0(latch[67]),
        .O(inv_out_68));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[69].latch_reg[69] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_69),
        .G(sreg[69]),
        .GE(1'b1),
        .Q(latch[69]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[69].latch_reg[69]_i_1 
       (.I0(latch[68]),
        .O(inv_out_69));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__18 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[70].latch_reg[70] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_70),
        .G(\sreg_reg_n_0_[70] ),
        .GE(1'b1),
        .Q(latch[70]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[70].latch_reg[70]_i_1 
       (.I0(latch[69]),
        .O(inv_out_70));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__18 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__18 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__18 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[41]),
        .Q(sreg[42]));
  FDCE \sreg_reg[43] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[42]),
        .Q(sreg[43]));
  FDCE \sreg_reg[44] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[43]),
        .Q(sreg[44]));
  FDCE \sreg_reg[45] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[44]),
        .Q(sreg[45]));
  FDCE \sreg_reg[46] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[45]),
        .Q(sreg[46]));
  FDCE \sreg_reg[47] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[46]),
        .Q(sreg[47]));
  FDCE \sreg_reg[48] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[47]),
        .Q(sreg[48]));
  FDCE \sreg_reg[49] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[48]),
        .Q(sreg[49]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[50] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[49]),
        .Q(sreg[50]));
  FDCE \sreg_reg[51] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[50]),
        .Q(sreg[51]));
  FDCE \sreg_reg[52] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[51]),
        .Q(sreg[52]));
  FDCE \sreg_reg[53] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[52]),
        .Q(sreg[53]));
  FDCE \sreg_reg[54] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[53]),
        .Q(sreg[54]));
  FDCE \sreg_reg[55] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[54]),
        .Q(sreg[55]));
  FDCE \sreg_reg[56] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[55]),
        .Q(sreg[56]));
  FDCE \sreg_reg[57] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[56]),
        .Q(sreg[57]));
  FDCE \sreg_reg[58] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[57]),
        .Q(sreg[58]));
  FDCE \sreg_reg[59] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[58]),
        .Q(sreg[59]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[60] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[59]),
        .Q(sreg[60]));
  FDCE \sreg_reg[61] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[60]),
        .Q(sreg[61]));
  FDCE \sreg_reg[62] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[61]),
        .Q(sreg[62]));
  FDCE \sreg_reg[63] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[62]),
        .Q(sreg[63]));
  FDCE \sreg_reg[64] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[63]),
        .Q(sreg[64]));
  FDCE \sreg_reg[65] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[64]),
        .Q(sreg[65]));
  FDCE \sreg_reg[66] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[65]),
        .Q(sreg[66]));
  FDCE \sreg_reg[67] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[66]),
        .Q(sreg[67]));
  FDCE \sreg_reg[68] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[67]),
        .Q(sreg[68]));
  FDCE \sreg_reg[69] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[68]),
        .Q(sreg[69]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[70] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[69]),
        .Q(\sreg_reg_n_0_[70] ));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(latch[70]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(reset_n_0),
        .D(\sync_reg_n_0_[0] ),
        .Q(Q));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized5
   (Q,
    \sreg_reg[38]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[38]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [38:0]latch;
  wire [37:0]sreg;
  wire \sreg_reg[38]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__2 
       (.I0(latch[38]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__3 
       (.I0(Q),
        .O(\sreg_reg[38]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__2 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__2 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__2 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__2 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__2 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__2 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__2 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__2 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__2 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__2 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__2 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__2 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__2 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__2 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__2 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__2 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__2 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__2 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__2 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__2 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__2 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__2 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__2 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__2 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__2 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__1 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__1 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__0 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__0 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(Q),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__2 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__2 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__2 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__2 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__2 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__2 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__2 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(Q));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[38]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized7
   (Q,
    \sreg_reg[40]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[40]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [40:0]latch;
  wire [39:0]sreg;
  wire \sreg_reg[40]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__3 
       (.I0(latch[40]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__4 
       (.I0(Q),
        .O(\sreg_reg[40]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__3 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__3 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__3 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__3 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__3 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__3 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__3 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__3 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__3 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__3 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__3 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__3 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__3 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__3 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__3 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__3 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__3 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__3 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__3 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__3 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__3 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__3 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__3 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__3 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__3 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__2 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__2 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__1 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__1 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__0 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__0 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__3 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(Q),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__3 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__3 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__3 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__3 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__3 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__3 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(Q));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[40]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized9
   (Q,
    \sreg_reg[42]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    \sync_reg[0]_1 ,
    D);
  output [0:0]Q;
  output \sreg_reg[42]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input \sync_reg[0]_1 ;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_15;
  wire inv_out_16;
  wire inv_out_17;
  wire inv_out_18;
  wire inv_out_19;
  wire inv_out_2;
  wire inv_out_20;
  wire inv_out_21;
  wire inv_out_22;
  wire inv_out_23;
  wire inv_out_24;
  wire inv_out_25;
  wire inv_out_26;
  wire inv_out_27;
  wire inv_out_28;
  wire inv_out_29;
  wire inv_out_3;
  wire inv_out_30;
  wire inv_out_31;
  wire inv_out_32;
  wire inv_out_33;
  wire inv_out_34;
  wire inv_out_35;
  wire inv_out_36;
  wire inv_out_37;
  wire inv_out_38;
  wire inv_out_39;
  wire inv_out_4;
  wire inv_out_40;
  wire inv_out_41;
  wire inv_out_42;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [42:0]latch;
  wire [41:0]sreg;
  wire \sreg_reg[42]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg[0]_1 ;
  wire [0:0]\sync_reg[1]_0 ;
  wire \sync_reg_n_0_[0] ;

  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(latch[0]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__4 
       (.I0(latch[42]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__5 
       (.I0(Q),
        .O(\sreg_reg[42]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_10),
        .G(sreg[10]),
        .GE(1'b1),
        .Q(latch[10]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[10].latch_reg[10]_i_1__4 
       (.I0(latch[9]),
        .O(inv_out_10));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[11].latch_reg[11] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_11),
        .G(sreg[11]),
        .GE(1'b1),
        .Q(latch[11]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[11].latch_reg[11]_i_1__4 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(sreg[12]),
        .GE(1'b1),
        .Q(latch[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[12].latch_reg[12]_i_1__4 
       (.I0(latch[11]),
        .O(inv_out_12));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[13].latch_reg[13] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_13),
        .G(sreg[13]),
        .GE(1'b1),
        .Q(latch[13]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[13].latch_reg[13]_i_1__4 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(sreg[14]),
        .GE(1'b1),
        .Q(latch[14]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[14].latch_reg[14]_i_1__4 
       (.I0(latch[13]),
        .O(inv_out_14));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[15].latch_reg[15] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_15),
        .G(sreg[15]),
        .GE(1'b1),
        .Q(latch[15]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[15].latch_reg[15]_i_1__4 
       (.I0(latch[14]),
        .O(inv_out_15));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[16].latch_reg[16] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_16),
        .G(sreg[16]),
        .GE(1'b1),
        .Q(latch[16]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[16].latch_reg[16]_i_1__4 
       (.I0(latch[15]),
        .O(inv_out_16));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[17].latch_reg[17] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_17),
        .G(sreg[17]),
        .GE(1'b1),
        .Q(latch[17]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[17].latch_reg[17]_i_1__4 
       (.I0(latch[16]),
        .O(inv_out_17));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[18].latch_reg[18] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_18),
        .G(sreg[18]),
        .GE(1'b1),
        .Q(latch[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[18].latch_reg[18]_i_1__4 
       (.I0(latch[17]),
        .O(inv_out_18));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[19].latch_reg[19] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_19),
        .G(sreg[19]),
        .GE(1'b1),
        .Q(latch[19]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[19].latch_reg[19]_i_1__4 
       (.I0(latch[18]),
        .O(inv_out_19));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[1].latch_reg[1] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_1),
        .G(sreg[1]),
        .GE(1'b1),
        .Q(latch[1]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__4 
       (.I0(latch[0]),
        .O(inv_out_1));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[20].latch_reg[20] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_20),
        .G(sreg[20]),
        .GE(1'b1),
        .Q(latch[20]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[20].latch_reg[20]_i_1__4 
       (.I0(latch[19]),
        .O(inv_out_20));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[21].latch_reg[21] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_21),
        .G(sreg[21]),
        .GE(1'b1),
        .Q(latch[21]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[21].latch_reg[21]_i_1__4 
       (.I0(latch[20]),
        .O(inv_out_21));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[22].latch_reg[22] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_22),
        .G(sreg[22]),
        .GE(1'b1),
        .Q(latch[22]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[22].latch_reg[22]_i_1__4 
       (.I0(latch[21]),
        .O(inv_out_22));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[23].latch_reg[23] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_23),
        .G(sreg[23]),
        .GE(1'b1),
        .Q(latch[23]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[23].latch_reg[23]_i_1__4 
       (.I0(latch[22]),
        .O(inv_out_23));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[24].latch_reg[24] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_24),
        .G(sreg[24]),
        .GE(1'b1),
        .Q(latch[24]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[24].latch_reg[24]_i_1__4 
       (.I0(latch[23]),
        .O(inv_out_24));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[25].latch_reg[25] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_25),
        .G(sreg[25]),
        .GE(1'b1),
        .Q(latch[25]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[25].latch_reg[25]_i_1__4 
       (.I0(latch[24]),
        .O(inv_out_25));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[26].latch_reg[26] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_26),
        .G(sreg[26]),
        .GE(1'b1),
        .Q(latch[26]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[26].latch_reg[26]_i_1__4 
       (.I0(latch[25]),
        .O(inv_out_26));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[27].latch_reg[27] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_27),
        .G(sreg[27]),
        .GE(1'b1),
        .Q(latch[27]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[27].latch_reg[27]_i_1__4 
       (.I0(latch[26]),
        .O(inv_out_27));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[28].latch_reg[28] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_28),
        .G(sreg[28]),
        .GE(1'b1),
        .Q(latch[28]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[28].latch_reg[28]_i_1__4 
       (.I0(latch[27]),
        .O(inv_out_28));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[29].latch_reg[29] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_29),
        .G(sreg[29]),
        .GE(1'b1),
        .Q(latch[29]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[29].latch_reg[29]_i_1__4 
       (.I0(latch[28]),
        .O(inv_out_29));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[2].latch_reg[2] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_2),
        .G(sreg[2]),
        .GE(1'b1),
        .Q(latch[2]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__4 
       (.I0(latch[1]),
        .O(inv_out_2));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[30].latch_reg[30] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_30),
        .G(sreg[30]),
        .GE(1'b1),
        .Q(latch[30]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[30].latch_reg[30]_i_1__4 
       (.I0(latch[29]),
        .O(inv_out_30));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[31].latch_reg[31] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_31),
        .G(sreg[31]),
        .GE(1'b1),
        .Q(latch[31]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[31].latch_reg[31]_i_1__4 
       (.I0(latch[30]),
        .O(inv_out_31));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[32].latch_reg[32] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_32),
        .G(sreg[32]),
        .GE(1'b1),
        .Q(latch[32]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[32].latch_reg[32]_i_1__4 
       (.I0(latch[31]),
        .O(inv_out_32));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[33].latch_reg[33] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_33),
        .G(sreg[33]),
        .GE(1'b1),
        .Q(latch[33]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[33].latch_reg[33]_i_1__3 
       (.I0(latch[32]),
        .O(inv_out_33));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[34].latch_reg[34] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_34),
        .G(sreg[34]),
        .GE(1'b1),
        .Q(latch[34]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[34].latch_reg[34]_i_1__3 
       (.I0(latch[33]),
        .O(inv_out_34));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[35].latch_reg[35] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_35),
        .G(sreg[35]),
        .GE(1'b1),
        .Q(latch[35]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[35].latch_reg[35]_i_1__2 
       (.I0(latch[34]),
        .O(inv_out_35));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[36].latch_reg[36] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_36),
        .G(sreg[36]),
        .GE(1'b1),
        .Q(latch[36]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[36].latch_reg[36]_i_1__2 
       (.I0(latch[35]),
        .O(inv_out_36));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[37].latch_reg[37] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_37),
        .G(sreg[37]),
        .GE(1'b1),
        .Q(latch[37]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[37].latch_reg[37]_i_1__1 
       (.I0(latch[36]),
        .O(inv_out_37));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[38].latch_reg[38] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_38),
        .G(sreg[38]),
        .GE(1'b1),
        .Q(latch[38]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[38].latch_reg[38]_i_1__1 
       (.I0(latch[37]),
        .O(inv_out_38));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[39].latch_reg[39] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_39),
        .G(sreg[39]),
        .GE(1'b1),
        .Q(latch[39]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[39].latch_reg[39]_i_1__0 
       (.I0(latch[38]),
        .O(inv_out_39));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[3].latch_reg[3] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_3),
        .G(sreg[3]),
        .GE(1'b1),
        .Q(latch[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__4 
       (.I0(latch[2]),
        .O(inv_out_3));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[40].latch_reg[40] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_40),
        .G(sreg[40]),
        .GE(1'b1),
        .Q(latch[40]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[40].latch_reg[40]_i_1__0 
       (.I0(latch[39]),
        .O(inv_out_40));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[41].latch_reg[41] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_41),
        .G(sreg[41]),
        .GE(1'b1),
        .Q(latch[41]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[41].latch_reg[41]_i_1 
       (.I0(latch[40]),
        .O(inv_out_41));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[42].latch_reg[42] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_42),
        .G(Q),
        .GE(1'b1),
        .Q(latch[42]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[42].latch_reg[42]_i_1 
       (.I0(latch[41]),
        .O(inv_out_42));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[4].latch_reg[4] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_4),
        .G(sreg[4]),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__4 
       (.I0(latch[3]),
        .O(inv_out_4));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[5].latch_reg[5] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_5),
        .G(sreg[5]),
        .GE(1'b1),
        .Q(latch[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__4 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(sreg[6]),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__4 
       (.I0(latch[5]),
        .O(inv_out_6));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[7].latch_reg[7] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_7),
        .G(sreg[7]),
        .GE(1'b1),
        .Q(latch[7]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1__4 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(sreg[8]),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1__4 
       (.I0(latch[7]),
        .O(inv_out_8));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[9].latch_reg[9] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_9),
        .G(sreg[9]),
        .GE(1'b1),
        .Q(latch[9]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[9].latch_reg[9]_i_1__4 
       (.I0(latch[8]),
        .O(inv_out_9));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[13]),
        .Q(sreg[14]));
  FDCE \sreg_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[14]),
        .Q(sreg[15]));
  FDCE \sreg_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[15]),
        .Q(sreg[16]));
  FDCE \sreg_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[16]),
        .Q(sreg[17]));
  FDCE \sreg_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[17]),
        .Q(sreg[18]));
  FDCE \sreg_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[18]),
        .Q(sreg[19]));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[19]),
        .Q(sreg[20]));
  FDCE \sreg_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[20]),
        .Q(sreg[21]));
  FDCE \sreg_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[21]),
        .Q(sreg[22]));
  FDCE \sreg_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[22]),
        .Q(sreg[23]));
  FDCE \sreg_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[23]),
        .Q(sreg[24]));
  FDCE \sreg_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[24]),
        .Q(sreg[25]));
  FDCE \sreg_reg[26] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[25]),
        .Q(sreg[26]));
  FDCE \sreg_reg[27] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[26]),
        .Q(sreg[27]));
  FDCE \sreg_reg[28] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[27]),
        .Q(sreg[28]));
  FDCE \sreg_reg[29] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[28]),
        .Q(sreg[29]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[29]),
        .Q(sreg[30]));
  FDCE \sreg_reg[31] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[30]),
        .Q(sreg[31]));
  FDCE \sreg_reg[32] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[31]),
        .Q(sreg[32]));
  FDCE \sreg_reg[33] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[32]),
        .Q(sreg[33]));
  FDCE \sreg_reg[34] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[33]),
        .Q(sreg[34]));
  FDCE \sreg_reg[35] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[34]),
        .Q(sreg[35]));
  FDCE \sreg_reg[36] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[35]),
        .Q(sreg[36]));
  FDCE \sreg_reg[37] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[36]),
        .Q(sreg[37]));
  FDCE \sreg_reg[38] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[37]),
        .Q(sreg[38]));
  FDCE \sreg_reg[39] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[38]),
        .Q(sreg[39]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[40] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[39]),
        .Q(sreg[40]));
  FDCE \sreg_reg[41] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[40]),
        .Q(sreg[41]));
  FDCE \sreg_reg[42] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[41]),
        .Q(Q));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(latch[42]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\sync_reg[0]_1 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* NUM_CELLS = "20" *) (* NUM_INV_START = "33" *) (* NUM_RAW_BITS = "128" *) 
(* ORIG_REF_NAME = "top" *) (* SIM_MODE = "1'b0" *) 
module design_1_top_0_0_top
   (clk,
    reset_n,
    enable_trng,
    ena,
    wea,
    addra,
    dina,
    douta,
    rsta_busy,
    rstb_busy,
    bram_full);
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

  wire [31:0]addra;
  wire [11:2]bram_addrb;
  wire [31:0]bram_dinb;
  wire bram_enb;
  wire bram_full;
  wire [3:0]bram_web;
  wire bridge_inst_n_2;
  wire clk;
  wire [31:0]dina;
  wire [30:24]dinb0;
  wire [31:0]douta;
  wire ena;
  wire enable_trng;
  wire [7:7]neo_data_out;
  wire neo_inst_n_0;
  wire neo_valid;
  wire reset_n;
  wire rsta_busy;
  wire rstb_busy;
  wire [3:0]wea;
  wire [31:0]NLW_bram_inst_doutb_UNCONNECTED;

  (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
  design_1_top_0_0_blk_mem_gen_0 bram_inst
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,bram_addrb,1'b0,1'b0}),
        .clka(clk),
        .clkb(clk),
        .dina(dina),
        .dinb(bram_dinb),
        .douta(douta),
        .doutb(NLW_bram_inst_doutb_UNCONNECTED[31:0]),
        .ena(ena),
        .enb(bram_enb),
        .rsta(neo_inst_n_0),
        .rsta_busy(rsta_busy),
        .rstb(neo_inst_n_0),
        .rstb_busy(rstb_busy),
        .wea(wea),
        .web(bram_web));
  design_1_top_0_0_dma_to_bram_bridge bridge_inst
       (.Q(neo_valid),
        .\addrb_reg[11]_0 (bram_addrb),
        .clk(clk),
        .\dinb_reg[31]_0 (bram_dinb),
        .\dinb_reg[31]_1 ({neo_data_out,dinb0}),
        .enable_trng(enable_trng),
        .enable_trng_0(bridge_inst_n_2),
        .enb(bram_enb),
        .full_reg_0(bram_full),
        .rstb(neo_inst_n_0),
        .\web_reg[3]_0 (bram_web));
  design_1_top_0_0_neoTRNG neo_inst
       (.Q(neo_valid),
        .clk(clk),
        .reset_n(reset_n),
        .rstb(neo_inst_n_0),
        .sample_en_reg_0(bridge_inst_n_2),
        .\sample_sreg_reg[7]_0 ({neo_data_out,dinb0}));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
