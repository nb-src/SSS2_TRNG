// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Sat Dec  5 12:52:09 2026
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

  (* NUM_CELLS = "3" *) 
  (* NUM_INV_START = "11" *) 
  (* NUM_RAW_BITS = "64" *) 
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
    rstb,
    full_reg_0,
    enable_trng_0,
    \dinb_reg[31]_0 ,
    \addrb_reg[11]_0 ,
    \web_reg[3]_0 ,
    clk,
    Q,
    enable_trng,
    reset_n,
    \dinb_reg[31]_1 );
  output enb;
  output rstb;
  output full_reg_0;
  output enable_trng_0;
  output [31:0]\dinb_reg[31]_0 ;
  output [9:0]\addrb_reg[11]_0 ;
  output [3:0]\web_reg[3]_0 ;
  input clk;
  input [0:0]Q;
  input enable_trng;
  input reset_n;
  input [7:0]\dinb_reg[31]_1 ;

  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire [0:0]Q;
  wire \addrb[11]_i_1_n_0 ;
  wire [9:0]\addrb_reg[11]_0 ;
  wire address_counter;
  wire \address_counter[1]_i_1_n_0 ;
  wire \address_counter[7]_i_2_n_0 ;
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
  wire full_i_3_n_0;
  wire full_reg_0;
  wire [9:0]p_0_in;
  wire reset_n;
  wire rstb;
  wire \web[0]_i_1_n_0 ;
  wire \web[1]_i_1_n_0 ;
  wire \web[2]_i_1_n_0 ;
  wire \web[3]_i_1_n_0 ;
  wire [3:0]\web_reg[3]_0 ;

  LUT5 #(
    .INIT(32'hB0BBA0AA)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(byte_counter),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(full_reg_0),
        .I3(Q),
        .I4(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEFEE0A00)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(byte_counter),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(full_reg_0),
        .I3(Q),
        .I4(\FSM_onehot_state_reg_n_0_[0] ),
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
    .INIT(8'h08)) 
    \addrb[11]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(Q),
        .I2(full_reg_0),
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
        .O(\address_counter[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \address_counter[2]_i_1 
       (.I0(address_counter_reg[1]),
        .I1(address_counter_reg[0]),
        .I2(address_counter_reg[2]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \address_counter[3]_i_1 
       (.I0(address_counter_reg[2]),
        .I1(address_counter_reg[0]),
        .I2(address_counter_reg[1]),
        .I3(address_counter_reg[3]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \address_counter[4]_i_1 
       (.I0(address_counter_reg[3]),
        .I1(address_counter_reg[1]),
        .I2(address_counter_reg[0]),
        .I3(address_counter_reg[2]),
        .I4(address_counter_reg[4]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \address_counter[5]_i_1 
       (.I0(address_counter_reg[4]),
        .I1(address_counter_reg[2]),
        .I2(address_counter_reg[0]),
        .I3(address_counter_reg[1]),
        .I4(address_counter_reg[3]),
        .I5(address_counter_reg[5]),
        .O(p_0_in[5]));
  LUT5 #(
    .INIT(32'hF7FF0800)) 
    \address_counter[6]_i_1 
       (.I0(address_counter_reg[5]),
        .I1(address_counter_reg[3]),
        .I2(\address_counter[7]_i_2_n_0 ),
        .I3(address_counter_reg[4]),
        .I4(address_counter_reg[6]),
        .O(p_0_in[6]));
  LUT6 #(
    .INIT(64'hF7FFFFFF08000000)) 
    \address_counter[7]_i_1 
       (.I0(address_counter_reg[6]),
        .I1(address_counter_reg[4]),
        .I2(\address_counter[7]_i_2_n_0 ),
        .I3(address_counter_reg[3]),
        .I4(address_counter_reg[5]),
        .I5(address_counter_reg[7]),
        .O(p_0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \address_counter[7]_i_2 
       (.I0(address_counter_reg[1]),
        .I1(address_counter_reg[0]),
        .I2(address_counter_reg[2]),
        .O(\address_counter[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hDF20)) 
    \address_counter[8]_i_1 
       (.I0(address_counter_reg[7]),
        .I1(full_i_2_n_0),
        .I2(address_counter_reg[6]),
        .I3(address_counter_reg[8]),
        .O(p_0_in[8]));
  LUT3 #(
    .INIT(8'h80)) 
    \address_counter[9]_i_1 
       (.I0(\byte_counter_reg_n_0_[1] ),
        .I1(\byte_counter_reg_n_0_[0] ),
        .I2(byte_counter),
        .O(address_counter));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hF7FF0800)) 
    \address_counter[9]_i_2 
       (.I0(address_counter_reg[8]),
        .I1(address_counter_reg[6]),
        .I2(full_i_2_n_0),
        .I3(address_counter_reg[7]),
        .I4(address_counter_reg[9]),
        .O(p_0_in[9]));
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
        .D(\address_counter[1]_i_1_n_0 ),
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
  LUT1 #(
    .INIT(2'h1)) 
    bram_inst_i_1
       (.I0(reset_n),
        .O(rstb));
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
    .INIT(64'h0000444000000000)) 
    \dinb[15]_i_1 
       (.I0(full_reg_0),
        .I1(Q),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(byte_counter),
        .I4(\byte_counter_reg_n_0_[1] ),
        .I5(\byte_counter_reg_n_0_[0] ),
        .O(\dinb[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000444000000000)) 
    \dinb[23]_i_1 
       (.I0(full_reg_0),
        .I1(Q),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(byte_counter),
        .I4(\byte_counter_reg_n_0_[0] ),
        .I5(\byte_counter_reg_n_0_[1] ),
        .O(\dinb[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4440000000000000)) 
    \dinb[31]_i_1 
       (.I0(full_reg_0),
        .I1(Q),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(byte_counter),
        .I4(\byte_counter_reg_n_0_[1] ),
        .I5(\byte_counter_reg_n_0_[0] ),
        .O(\dinb[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000004440)) 
    \dinb[7]_i_1 
       (.I0(full_reg_0),
        .I1(Q),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(byte_counter),
        .I4(\byte_counter_reg_n_0_[1] ),
        .I5(\byte_counter_reg_n_0_[0] ),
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
    .INIT(32'hFFFF4440)) 
    enb_i_1
       (.I0(full_reg_0),
        .I1(Q),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(byte_counter),
        .I4(\FSM_onehot_state_reg_n_0_[1] ),
        .O(enb_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h00E0)) 
    enb_i_2
       (.I0(byte_counter),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(Q),
        .I3(full_reg_0),
        .O(enb_i_2_n_0));
  FDCE enb_reg
       (.C(clk),
        .CE(enb_i_1_n_0),
        .CLR(rstb),
        .D(enb_i_2_n_0),
        .Q(enb));
  LUT6 #(
    .INIT(64'hFFFFFFFF20000000)) 
    full_i_1
       (.I0(address_counter_reg[7]),
        .I1(full_i_2_n_0),
        .I2(address_counter_reg[6]),
        .I3(address_counter_reg[8]),
        .I4(full_i_3_n_0),
        .I5(full_reg_0),
        .O(full_i_1_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    full_i_2
       (.I0(address_counter_reg[4]),
        .I1(address_counter_reg[2]),
        .I2(address_counter_reg[0]),
        .I3(address_counter_reg[1]),
        .I4(address_counter_reg[3]),
        .I5(address_counter_reg[5]),
        .O(full_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    full_i_3
       (.I0(address_counter_reg[9]),
        .I1(byte_counter),
        .I2(\byte_counter_reg_n_0_[1] ),
        .I3(\byte_counter_reg_n_0_[0] ),
        .O(full_i_3_n_0));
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
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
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
    .INIT(16'h4440)) 
    \web[1]_i_1 
       (.I0(\byte_counter_reg_n_0_[1] ),
        .I1(\byte_counter_reg_n_0_[0] ),
        .I2(byte_counter),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\web[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h4440)) 
    \web[2]_i_1 
       (.I0(\byte_counter_reg_n_0_[0] ),
        .I1(\byte_counter_reg_n_0_[1] ),
        .I2(byte_counter),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\web[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h8880)) 
    \web[3]_i_1 
       (.I0(\byte_counter_reg_n_0_[1] ),
        .I1(\byte_counter_reg_n_0_[0] ),
        .I2(byte_counter),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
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
   (Q,
    \sample_sreg_reg[7]_0 ,
    sample_en_reg_0,
    clk,
    rstb);
  output [0:0]Q;
  output [7:0]\sample_sreg_reg[7]_0 ;
  input sample_en_reg_0;
  input clk;
  input rstb;

  wire [0:0]Q;
  wire cell_rnd_2;
  wire clk;
  wire en_o;
  wire \entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[0].neoTRNG_cell_inst_n_3 ;
  wire \entropy_cell_gen[1].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[1].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[2].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ;
  wire [6:0]p_0_in;
  wire rnd_o;
  wire rnd_o0_in;
  wire rstb;
  wire \sample_cnt[6]_i_2_n_0 ;
  wire \sample_cnt_reg_n_0_[0] ;
  wire \sample_cnt_reg_n_0_[1] ;
  wire \sample_cnt_reg_n_0_[2] ;
  wire \sample_cnt_reg_n_0_[3] ;
  wire \sample_cnt_reg_n_0_[4] ;
  wire \sample_cnt_reg_n_0_[5] ;
  wire sample_en;
  wire sample_en_reg_0;
  wire \sample_sreg[2]_i_2_n_0 ;
  wire \sample_sreg[3]_i_1_n_0 ;
  wire \sample_sreg[4]_i_1_n_0 ;
  wire \sample_sreg[5]_i_1_n_0 ;
  wire \sample_sreg[6]_i_1_n_0 ;
  wire \sample_sreg[7]_i_1_n_0 ;
  wire [7:0]\sample_sreg_reg[7]_0 ;

  design_1_top_0_0_neoTRNG_cell \entropy_cell_gen[0].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ),
        .Q(en_o),
        .clk(clk),
        .rstb(rstb),
        .sample_en(sample_en),
        .\sample_sreg_reg[0] (\sample_sreg_reg[7]_0 [7]),
        .\sample_sreg_reg[0]_0 (rnd_o0_in),
        .\sample_sreg_reg[0]_1 (cell_rnd_2),
        .\sample_sreg_reg[0]_2 (Q),
        .\sreg_reg[10]_0 (\entropy_cell_gen[0].neoTRNG_cell_inst_n_3 ),
        .\sync_reg[1]_0 (rnd_o));
  design_1_top_0_0_neoTRNG_cell__parameterized1 \entropy_cell_gen[1].neoTRNG_cell_inst 
       (.D(en_o),
        .Q(\entropy_cell_gen[1].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .rstb(rstb),
        .\sreg_reg[12]_0 (\entropy_cell_gen[1].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[0].neoTRNG_cell_inst_n_3 ),
        .\sync_reg[1]_0 (rnd_o0_in));
  design_1_top_0_0_neoTRNG_cell__parameterized3 \entropy_cell_gen[2].neoTRNG_cell_inst 
       (.D({\entropy_cell_gen[2].neoTRNG_cell_inst_n_0 ,\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 }),
        .Q(cell_rnd_2),
        .clk(clk),
        .rstb(rstb),
        .\sample_sreg_reg[1] (rnd_o0_in),
        .\sample_sreg_reg[1]_0 (rnd_o),
        .\sample_sreg_reg[1]_1 (\sample_sreg[2]_i_2_n_0 ),
        .\sample_sreg_reg[2] ({\sample_sreg_reg[7]_0 [7],\sample_sreg_reg[7]_0 [1:0]}),
        .\sreg_reg[0]_0 (\entropy_cell_gen[1].neoTRNG_cell_inst_n_0 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[1].neoTRNG_cell_inst_n_1 ));
  LUT3 #(
    .INIT(8'h04)) 
    \sample_cnt[0]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h0220)) 
    \sample_cnt[1]_i_1 
       (.I0(sample_en),
        .I1(Q),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(\sample_cnt_reg_n_0_[1] ),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h07000800)) 
    \sample_cnt[2]_i_1 
       (.I0(\sample_cnt_reg_n_0_[0] ),
        .I1(\sample_cnt_reg_n_0_[1] ),
        .I2(Q),
        .I3(sample_en),
        .I4(\sample_cnt_reg_n_0_[2] ),
        .O(p_0_in[2]));
  LUT6 #(
    .INIT(64'h007F000000800000)) 
    \sample_cnt[3]_i_1 
       (.I0(\sample_cnt_reg_n_0_[1] ),
        .I1(\sample_cnt_reg_n_0_[0] ),
        .I2(\sample_cnt_reg_n_0_[2] ),
        .I3(Q),
        .I4(sample_en),
        .I5(\sample_cnt_reg_n_0_[3] ),
        .O(p_0_in[3]));
  LUT6 #(
    .INIT(64'h7FFF000080000000)) 
    \sample_cnt[4]_i_1 
       (.I0(\sample_cnt_reg_n_0_[2] ),
        .I1(\sample_cnt_reg_n_0_[0] ),
        .I2(\sample_cnt_reg_n_0_[1] ),
        .I3(\sample_cnt_reg_n_0_[3] ),
        .I4(\sample_sreg[2]_i_2_n_0 ),
        .I5(\sample_cnt_reg_n_0_[4] ),
        .O(p_0_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h2010)) 
    \sample_cnt[5]_i_1 
       (.I0(\sample_cnt[6]_i_2_n_0 ),
        .I1(Q),
        .I2(sample_en),
        .I3(\sample_cnt_reg_n_0_[5] ),
        .O(p_0_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    \sample_cnt[6]_i_1 
       (.I0(\sample_cnt_reg_n_0_[5] ),
        .I1(sample_en),
        .I2(Q),
        .I3(\sample_cnt[6]_i_2_n_0 ),
        .O(p_0_in[6]));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \sample_cnt[6]_i_2 
       (.I0(\sample_cnt_reg_n_0_[3] ),
        .I1(\sample_cnt_reg_n_0_[1] ),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(\sample_cnt_reg_n_0_[2] ),
        .I4(\sample_cnt_reg_n_0_[4] ),
        .O(\sample_cnt[6]_i_2_n_0 ));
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
        .Q(Q));
  FDCE sample_en_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sample_en_reg_0),
        .Q(sample_en));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \sample_sreg[2]_i_2 
       (.I0(sample_en),
        .I1(Q),
        .O(\sample_sreg[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \sample_sreg[3]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_sreg_reg[7]_0 [2]),
        .O(\sample_sreg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \sample_sreg[4]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_sreg_reg[7]_0 [3]),
        .O(\sample_sreg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \sample_sreg[5]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_sreg_reg[7]_0 [4]),
        .O(\sample_sreg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \sample_sreg[6]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_sreg_reg[7]_0 [5]),
        .O(\sample_sreg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \sample_sreg[7]_i_1 
       (.I0(Q),
        .I1(sample_en),
        .I2(\sample_sreg_reg[7]_0 [6]),
        .O(\sample_sreg[7]_i_1_n_0 ));
  FDCE \sample_sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ),
        .Q(\sample_sreg_reg[7]_0 [0]));
  FDCE \sample_sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .Q(\sample_sreg_reg[7]_0 [1]));
  FDCE \sample_sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\entropy_cell_gen[2].neoTRNG_cell_inst_n_0 ),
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
    D,
    \sync_reg[1]_0 ,
    \sreg_reg[10]_0 ,
    sample_en,
    \sample_sreg_reg[0] ,
    \sample_sreg_reg[0]_0 ,
    \sample_sreg_reg[0]_1 ,
    \sample_sreg_reg[0]_2 ,
    clk,
    rstb);
  output [0:0]Q;
  output [0:0]D;
  output [0:0]\sync_reg[1]_0 ;
  output \sreg_reg[10]_0 ;
  input sample_en;
  input [0:0]\sample_sreg_reg[0] ;
  input [0:0]\sample_sreg_reg[0]_0 ;
  input [0:0]\sample_sreg_reg[0]_1 ;
  input [0:0]\sample_sreg_reg[0]_2 ;
  input clk;
  input rstb;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_2;
  wire inv_out_3;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [10:0]latch;
  wire \ring_osc_gen[0].latch_reg[0]_i_2_n_0 ;
  wire rstb;
  wire sample_en;
  wire [0:0]\sample_sreg_reg[0] ;
  wire [0:0]\sample_sreg_reg[0]_0 ;
  wire [0:0]\sample_sreg_reg[0]_1 ;
  wire [0:0]\sample_sreg_reg[0]_2 ;
  wire [9:0]sreg;
  wire \sreg_reg[10]_0 ;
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
       (.I0(latch[10]),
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
        .O(\sreg_reg[10]_0 ));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[10].latch_reg[10] 
       (.CLR(\ring_osc_gen[0].latch_reg[0]_i_2_n_0 ),
        .D(inv_out_10),
        .G(Q),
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
  LUT6 #(
    .INIT(64'h0000699600000000)) 
    \sample_sreg[0]_i_1 
       (.I0(\sync_reg[1]_0 ),
        .I1(\sample_sreg_reg[0] ),
        .I2(\sample_sreg_reg[0]_0 ),
        .I3(\sample_sreg_reg[0]_1 ),
        .I4(\sample_sreg_reg[0]_2 ),
        .I5(sample_en),
        .O(D));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sample_en),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[9]),
        .Q(Q));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(latch[10]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized1
   (Q,
    \sreg_reg[12]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    rstb,
    D);
  output [0:0]Q;
  output \sreg_reg[12]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input \sync_reg[0]_0 ;
  input clk;
  input rstb;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_2;
  wire inv_out_3;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [12:0]latch;
  wire rstb;
  wire [11:0]sreg;
  wire \sreg_reg[12]_0 ;
  wire \sync_reg[0]_0 ;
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
    \ring_osc_gen[0].latch_reg[0]_i_1__0 
       (.I0(latch[12]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__1 
       (.I0(Q),
        .O(\sreg_reg[12]_0 ));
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
    \ring_osc_gen[11].latch_reg[11]_i_1 
       (.I0(latch[10]),
        .O(inv_out_11));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[12].latch_reg[12] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_12),
        .G(Q),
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
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(D),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[11]),
        .Q(Q));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(latch[12]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell__parameterized3
   (D,
    Q,
    \sync_reg[0]_0 ,
    \sample_sreg_reg[1] ,
    \sample_sreg_reg[2] ,
    \sample_sreg_reg[1]_0 ,
    \sample_sreg_reg[1]_1 ,
    clk,
    rstb,
    \sreg_reg[0]_0 );
  output [1:0]D;
  output [0:0]Q;
  input \sync_reg[0]_0 ;
  input [0:0]\sample_sreg_reg[1] ;
  input [2:0]\sample_sreg_reg[2] ;
  input [0:0]\sample_sreg_reg[1]_0 ;
  input \sample_sreg_reg[1]_1 ;
  input clk;
  input rstb;
  input [0:0]\sreg_reg[0]_0 ;

  wire [1:0]D;
  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_10;
  wire inv_out_11;
  wire inv_out_12;
  wire inv_out_13;
  wire inv_out_14;
  wire inv_out_2;
  wire inv_out_3;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire inv_out_9;
  wire [14:0]latch;
  wire rstb;
  wire [0:0]\sample_sreg_reg[1] ;
  wire [0:0]\sample_sreg_reg[1]_0 ;
  wire \sample_sreg_reg[1]_1 ;
  wire [2:0]\sample_sreg_reg[2] ;
  wire [13:0]sreg;
  wire [0:0]\sreg_reg[0]_0 ;
  wire \sreg_reg_n_0_[14] ;
  wire \sync_reg[0]_0 ;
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
       (.I0(latch[14]),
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
    \ring_osc_gen[13].latch_reg[13]_i_1 
       (.I0(latch[12]),
        .O(inv_out_13));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[14].latch_reg[14] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_14),
        .G(\sreg_reg_n_0_[14] ),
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
  LUT6 #(
    .INIT(64'h9669000069960000)) 
    \sample_sreg[1]_i_1 
       (.I0(Q),
        .I1(\sample_sreg_reg[1] ),
        .I2(\sample_sreg_reg[2] [2]),
        .I3(\sample_sreg_reg[1]_0 ),
        .I4(\sample_sreg_reg[1]_1 ),
        .I5(\sample_sreg_reg[2] [0]),
        .O(D[0]));
  LUT6 #(
    .INIT(64'h9669000069960000)) 
    \sample_sreg[2]_i_1 
       (.I0(Q),
        .I1(\sample_sreg_reg[1] ),
        .I2(\sample_sreg_reg[2] [2]),
        .I3(\sample_sreg_reg[1]_0 ),
        .I4(\sample_sreg_reg[1]_1 ),
        .I5(\sample_sreg_reg[2] [1]),
        .O(D[1]));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\sreg_reg[0]_0 ),
        .Q(sreg[0]));
  FDCE \sreg_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[9]),
        .Q(sreg[10]));
  FDCE \sreg_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[10]),
        .Q(sreg[11]));
  FDCE \sreg_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[11]),
        .Q(sreg[12]));
  FDCE \sreg_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[12]),
        .Q(sreg[13]));
  FDCE \sreg_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[13]),
        .Q(\sreg_reg_n_0_[14] ));
  FDCE \sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE \sreg_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE \sreg_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE \sreg_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE \sreg_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE \sreg_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE \sreg_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE \sreg_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[7]),
        .Q(sreg[8]));
  FDCE \sreg_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sreg[8]),
        .Q(sreg[9]));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(latch[14]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\sync_reg_n_0_[0] ),
        .Q(Q));
endmodule

(* NUM_CELLS = "3" *) (* NUM_INV_START = "11" *) (* NUM_RAW_BITS = "64" *) 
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
  wire bridge_inst_n_1;
  wire bridge_inst_n_3;
  wire clk;
  wire [31:0]dina;
  wire [30:24]dinb0;
  wire [31:0]douta;
  wire ena;
  wire enable_trng;
  wire [7:7]neo_data_out;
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
        .rsta(bridge_inst_n_1),
        .rsta_busy(rsta_busy),
        .rstb(bridge_inst_n_1),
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
        .enable_trng_0(bridge_inst_n_3),
        .enb(bram_enb),
        .full_reg_0(bram_full),
        .reset_n(reset_n),
        .rstb(bridge_inst_n_1),
        .\web_reg[3]_0 (bram_web));
  design_1_top_0_0_neoTRNG neo_inst
       (.Q(neo_valid),
        .clk(clk),
        .rstb(bridge_inst_n_1),
        .sample_en_reg_0(bridge_inst_n_3),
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
