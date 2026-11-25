// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Wed Nov 25 20:05:31 2026
// Host        : Victor running 64-bit unknown
// Command     : write_verilog -force -mode funcsim
//               /home/nick/uni/SSS/SSS2_TRNG/project_1test_newneotrng/project_1test.gen/sources_1/bd/design_1/ip/design_1_top_0_0/design_1_top_0_0_sim_netlist.v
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
  (* NUM_INV_START = "5" *) 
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
    \addrb_reg[12]_0 ,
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
  output [12:0]\addrb_reg[12]_0 ;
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
  wire \addrb[12]_i_1_n_0 ;
  wire [12:0]\addrb_reg[12]_0 ;
  wire address_counter;
  wire \address_counter[0]_i_3_n_0 ;
  wire \address_counter[0]_i_4_n_0 ;
  wire \address_counter[0]_i_5_n_0 ;
  wire \address_counter[0]_i_6_n_0 ;
  wire \address_counter[0]_i_7_n_0 ;
  wire \address_counter[12]_i_2_n_0 ;
  wire \address_counter[4]_i_2_n_0 ;
  wire \address_counter[4]_i_3_n_0 ;
  wire \address_counter[4]_i_4_n_0 ;
  wire \address_counter[4]_i_5_n_0 ;
  wire \address_counter[8]_i_2_n_0 ;
  wire \address_counter[8]_i_3_n_0 ;
  wire \address_counter[8]_i_4_n_0 ;
  wire \address_counter[8]_i_5_n_0 ;
  wire [12:0]address_counter_reg;
  wire \address_counter_reg[0]_i_2_n_0 ;
  wire \address_counter_reg[0]_i_2_n_1 ;
  wire \address_counter_reg[0]_i_2_n_2 ;
  wire \address_counter_reg[0]_i_2_n_3 ;
  wire \address_counter_reg[0]_i_2_n_4 ;
  wire \address_counter_reg[0]_i_2_n_5 ;
  wire \address_counter_reg[0]_i_2_n_6 ;
  wire \address_counter_reg[0]_i_2_n_7 ;
  wire \address_counter_reg[12]_i_1_n_7 ;
  wire \address_counter_reg[4]_i_1_n_0 ;
  wire \address_counter_reg[4]_i_1_n_1 ;
  wire \address_counter_reg[4]_i_1_n_2 ;
  wire \address_counter_reg[4]_i_1_n_3 ;
  wire \address_counter_reg[4]_i_1_n_4 ;
  wire \address_counter_reg[4]_i_1_n_5 ;
  wire \address_counter_reg[4]_i_1_n_6 ;
  wire \address_counter_reg[4]_i_1_n_7 ;
  wire \address_counter_reg[8]_i_1_n_0 ;
  wire \address_counter_reg[8]_i_1_n_1 ;
  wire \address_counter_reg[8]_i_1_n_2 ;
  wire \address_counter_reg[8]_i_1_n_3 ;
  wire \address_counter_reg[8]_i_1_n_4 ;
  wire \address_counter_reg[8]_i_1_n_5 ;
  wire \address_counter_reg[8]_i_1_n_6 ;
  wire \address_counter_reg[8]_i_1_n_7 ;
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
  wire full_i_4_n_0;
  wire full_i_5_n_0;
  wire full_reg_0;
  wire reset_n;
  wire rstb;
  wire \web[0]_i_1_n_0 ;
  wire \web[1]_i_1_n_0 ;
  wire \web[2]_i_1_n_0 ;
  wire \web[3]_i_1_n_0 ;
  wire [3:0]\web_reg[3]_0 ;
  wire [3:0]\NLW_address_counter_reg[12]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_address_counter_reg[12]_i_1_O_UNCONNECTED ;

  LUT5 #(
    .INIT(32'hA0AAE0EE)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(byte_counter),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(full_reg_0),
        .I3(Q),
        .I4(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hCECC8E88)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(byte_counter),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(full_reg_0),
        .I3(Q),
        .I4(\FSM_onehot_state_reg_n_0_[1] ),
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
    \addrb[12]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(full_reg_0),
        .I2(Q),
        .O(\addrb[12]_i_1_n_0 ));
  FDCE \addrb_reg[0] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[0]),
        .Q(\addrb_reg[12]_0 [0]));
  FDCE \addrb_reg[10] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[10]),
        .Q(\addrb_reg[12]_0 [10]));
  FDCE \addrb_reg[11] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[11]),
        .Q(\addrb_reg[12]_0 [11]));
  FDCE \addrb_reg[12] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[12]),
        .Q(\addrb_reg[12]_0 [12]));
  FDCE \addrb_reg[1] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[1]),
        .Q(\addrb_reg[12]_0 [1]));
  FDCE \addrb_reg[2] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[2]),
        .Q(\addrb_reg[12]_0 [2]));
  FDCE \addrb_reg[3] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[3]),
        .Q(\addrb_reg[12]_0 [3]));
  FDCE \addrb_reg[4] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[4]),
        .Q(\addrb_reg[12]_0 [4]));
  FDCE \addrb_reg[5] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[5]),
        .Q(\addrb_reg[12]_0 [5]));
  FDCE \addrb_reg[6] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[6]),
        .Q(\addrb_reg[12]_0 [6]));
  FDCE \addrb_reg[7] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[7]),
        .Q(\addrb_reg[12]_0 [7]));
  FDCE \addrb_reg[8] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[8]),
        .Q(\addrb_reg[12]_0 [8]));
  FDCE \addrb_reg[9] 
       (.C(clk),
        .CE(\addrb[12]_i_1_n_0 ),
        .CLR(rstb),
        .D(address_counter_reg[9]),
        .Q(\addrb_reg[12]_0 [9]));
  LUT3 #(
    .INIT(8'h80)) 
    \address_counter[0]_i_1 
       (.I0(byte_counter),
        .I1(\byte_counter_reg_n_0_[1] ),
        .I2(\byte_counter_reg_n_0_[0] ),
        .O(address_counter));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \address_counter[0]_i_3 
       (.I0(address_counter_reg[0]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \address_counter[0]_i_4 
       (.I0(address_counter_reg[3]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \address_counter[0]_i_5 
       (.I0(address_counter_reg[2]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \address_counter[0]_i_6 
       (.I0(address_counter_reg[1]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h1555555555555555)) 
    \address_counter[0]_i_7 
       (.I0(address_counter_reg[0]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \address_counter[12]_i_2 
       (.I0(address_counter_reg[12]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \address_counter[4]_i_2 
       (.I0(address_counter_reg[7]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h7F00FF00)) 
    \address_counter[4]_i_3 
       (.I0(full_i_3_n_0),
        .I1(address_counter_reg[4]),
        .I2(address_counter_reg[5]),
        .I3(address_counter_reg[6]),
        .I4(full_i_5_n_0),
        .O(\address_counter[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h70F0F0F0)) 
    \address_counter[4]_i_4 
       (.I0(full_i_3_n_0),
        .I1(address_counter_reg[4]),
        .I2(address_counter_reg[5]),
        .I3(address_counter_reg[6]),
        .I4(full_i_5_n_0),
        .O(\address_counter[4]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h4CCCCCCC)) 
    \address_counter[4]_i_5 
       (.I0(full_i_3_n_0),
        .I1(address_counter_reg[4]),
        .I2(address_counter_reg[5]),
        .I3(address_counter_reg[6]),
        .I4(full_i_5_n_0),
        .O(\address_counter[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \address_counter[8]_i_2 
       (.I0(address_counter_reg[11]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \address_counter[8]_i_3 
       (.I0(address_counter_reg[10]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \address_counter[8]_i_4 
       (.I0(address_counter_reg[9]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \address_counter[8]_i_5 
       (.I0(address_counter_reg[8]),
        .I1(full_i_3_n_0),
        .I2(address_counter_reg[4]),
        .I3(address_counter_reg[5]),
        .I4(address_counter_reg[6]),
        .I5(full_i_5_n_0),
        .O(\address_counter[8]_i_5_n_0 ));
  FDCE \address_counter_reg[0] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[0]_i_2_n_7 ),
        .Q(address_counter_reg[0]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \address_counter_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\address_counter_reg[0]_i_2_n_0 ,\address_counter_reg[0]_i_2_n_1 ,\address_counter_reg[0]_i_2_n_2 ,\address_counter_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\address_counter[0]_i_3_n_0 }),
        .O({\address_counter_reg[0]_i_2_n_4 ,\address_counter_reg[0]_i_2_n_5 ,\address_counter_reg[0]_i_2_n_6 ,\address_counter_reg[0]_i_2_n_7 }),
        .S({\address_counter[0]_i_4_n_0 ,\address_counter[0]_i_5_n_0 ,\address_counter[0]_i_6_n_0 ,\address_counter[0]_i_7_n_0 }));
  FDCE \address_counter_reg[10] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[8]_i_1_n_5 ),
        .Q(address_counter_reg[10]));
  FDCE \address_counter_reg[11] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[8]_i_1_n_4 ),
        .Q(address_counter_reg[11]));
  FDCE \address_counter_reg[12] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[12]_i_1_n_7 ),
        .Q(address_counter_reg[12]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \address_counter_reg[12]_i_1 
       (.CI(\address_counter_reg[8]_i_1_n_0 ),
        .CO(\NLW_address_counter_reg[12]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_address_counter_reg[12]_i_1_O_UNCONNECTED [3:1],\address_counter_reg[12]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,\address_counter[12]_i_2_n_0 }));
  FDCE \address_counter_reg[1] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[0]_i_2_n_6 ),
        .Q(address_counter_reg[1]));
  FDCE \address_counter_reg[2] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[0]_i_2_n_5 ),
        .Q(address_counter_reg[2]));
  FDCE \address_counter_reg[3] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[0]_i_2_n_4 ),
        .Q(address_counter_reg[3]));
  FDCE \address_counter_reg[4] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[4]_i_1_n_7 ),
        .Q(address_counter_reg[4]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \address_counter_reg[4]_i_1 
       (.CI(\address_counter_reg[0]_i_2_n_0 ),
        .CO({\address_counter_reg[4]_i_1_n_0 ,\address_counter_reg[4]_i_1_n_1 ,\address_counter_reg[4]_i_1_n_2 ,\address_counter_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\address_counter_reg[4]_i_1_n_4 ,\address_counter_reg[4]_i_1_n_5 ,\address_counter_reg[4]_i_1_n_6 ,\address_counter_reg[4]_i_1_n_7 }),
        .S({\address_counter[4]_i_2_n_0 ,\address_counter[4]_i_3_n_0 ,\address_counter[4]_i_4_n_0 ,\address_counter[4]_i_5_n_0 }));
  FDCE \address_counter_reg[5] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[4]_i_1_n_6 ),
        .Q(address_counter_reg[5]));
  FDCE \address_counter_reg[6] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[4]_i_1_n_5 ),
        .Q(address_counter_reg[6]));
  FDCE \address_counter_reg[7] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[4]_i_1_n_4 ),
        .Q(address_counter_reg[7]));
  FDCE \address_counter_reg[8] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[8]_i_1_n_7 ),
        .Q(address_counter_reg[8]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \address_counter_reg[8]_i_1 
       (.CI(\address_counter_reg[4]_i_1_n_0 ),
        .CO({\address_counter_reg[8]_i_1_n_0 ,\address_counter_reg[8]_i_1_n_1 ,\address_counter_reg[8]_i_1_n_2 ,\address_counter_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\address_counter_reg[8]_i_1_n_4 ,\address_counter_reg[8]_i_1_n_5 ,\address_counter_reg[8]_i_1_n_6 ,\address_counter_reg[8]_i_1_n_7 }),
        .S({\address_counter[8]_i_2_n_0 ,\address_counter[8]_i_3_n_0 ,\address_counter[8]_i_4_n_0 ,\address_counter[8]_i_5_n_0 }));
  FDCE \address_counter_reg[9] 
       (.C(clk),
        .CE(address_counter),
        .CLR(rstb),
        .D(\address_counter_reg[8]_i_1_n_6 ),
        .Q(address_counter_reg[9]));
  LUT1 #(
    .INIT(2'h1)) 
    bram_inst_i_1
       (.I0(reset_n),
        .O(rstb));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \byte_counter[0]_i_1 
       (.I0(byte_counter),
        .I1(\byte_counter_reg_n_0_[0] ),
        .O(\byte_counter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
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
    .INIT(64'h0020002000200000)) 
    \dinb[15]_i_1 
       (.I0(\byte_counter_reg_n_0_[0] ),
        .I1(\byte_counter_reg_n_0_[1] ),
        .I2(Q),
        .I3(full_reg_0),
        .I4(byte_counter),
        .I5(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\dinb[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0020002000200000)) 
    \dinb[23]_i_1 
       (.I0(\byte_counter_reg_n_0_[1] ),
        .I1(\byte_counter_reg_n_0_[0] ),
        .I2(Q),
        .I3(full_reg_0),
        .I4(byte_counter),
        .I5(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\dinb[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0080008000800000)) 
    \dinb[31]_i_1 
       (.I0(\byte_counter_reg_n_0_[1] ),
        .I1(\byte_counter_reg_n_0_[0] ),
        .I2(Q),
        .I3(full_reg_0),
        .I4(byte_counter),
        .I5(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\dinb[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0010001000100000)) 
    \dinb[7]_i_1 
       (.I0(\byte_counter_reg_n_0_[0] ),
        .I1(\byte_counter_reg_n_0_[1] ),
        .I2(Q),
        .I3(full_reg_0),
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
    .INIT(32'hAFAAAEAA)) 
    enb_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(byte_counter),
        .I2(full_reg_0),
        .I3(Q),
        .I4(\FSM_onehot_state_reg_n_0_[0] ),
        .O(enb_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0C08)) 
    enb_i_2
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(Q),
        .I2(full_reg_0),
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
       (.I0(full_i_2_n_0),
        .I1(full_i_3_n_0),
        .I2(full_i_4_n_0),
        .I3(full_i_5_n_0),
        .I4(byte_counter),
        .I5(full_reg_0),
        .O(full_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    full_i_2
       (.I0(\byte_counter_reg_n_0_[0] ),
        .I1(\byte_counter_reg_n_0_[1] ),
        .O(full_i_2_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    full_i_3
       (.I0(address_counter_reg[1]),
        .I1(address_counter_reg[0]),
        .I2(address_counter_reg[3]),
        .I3(address_counter_reg[2]),
        .O(full_i_3_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    full_i_4
       (.I0(address_counter_reg[6]),
        .I1(address_counter_reg[5]),
        .I2(address_counter_reg[4]),
        .O(full_i_4_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    full_i_5
       (.I0(address_counter_reg[10]),
        .I1(address_counter_reg[12]),
        .I2(address_counter_reg[11]),
        .I3(address_counter_reg[9]),
        .I4(address_counter_reg[7]),
        .I5(address_counter_reg[8]),
        .O(full_i_5_n_0));
  FDCE full_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(full_i_1_n_0),
        .Q(full_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h2)) 
    sample_en_i_1
       (.I0(enable_trng),
        .I1(full_reg_0),
        .O(enable_trng_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h1110)) 
    \web[0]_i_1 
       (.I0(\byte_counter_reg_n_0_[0] ),
        .I1(\byte_counter_reg_n_0_[1] ),
        .I2(byte_counter),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\web[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h4440)) 
    \web[1]_i_1 
       (.I0(\byte_counter_reg_n_0_[1] ),
        .I1(\byte_counter_reg_n_0_[0] ),
        .I2(byte_counter),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\web[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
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
       (.I0(\byte_counter_reg_n_0_[0] ),
        .I1(\byte_counter_reg_n_0_[1] ),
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
  wire cell_rnd_1;
  wire cell_rnd_2;
  wire clk;
  wire \debias_sreg_reg_n_0_[0] ;
  wire \debias_sreg_reg_n_0_[1] ;
  wire debias_state;
  wire debias_state0;
  wire en_o;
  wire \entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[1].neoTRNG_cell_inst_n_0 ;
  wire \entropy_cell_gen[1].neoTRNG_cell_inst_n_1 ;
  wire [0:0]p_1_out__0;
  wire rnd_o;
  wire rstb;
  wire \sample_cnt[0]_i_1_n_0 ;
  wire \sample_cnt[1]_i_1_n_0 ;
  wire \sample_cnt[2]_i_1_n_0 ;
  wire \sample_cnt[3]_i_1_n_0 ;
  wire \sample_cnt[4]_i_1_n_0 ;
  wire \sample_cnt_reg_n_0_[0] ;
  wire \sample_cnt_reg_n_0_[1] ;
  wire \sample_cnt_reg_n_0_[2] ;
  wire \sample_cnt_reg_n_0_[3] ;
  wire sample_en;
  wire sample_en_reg_0;
  wire sample_sreg;
  wire \sample_sreg[0]_i_1_n_0 ;
  wire \sample_sreg[1]_i_1_n_0 ;
  wire \sample_sreg[2]_i_1_n_0 ;
  wire \sample_sreg[3]_i_1_n_0 ;
  wire \sample_sreg[4]_i_1_n_0 ;
  wire \sample_sreg[5]_i_1_n_0 ;
  wire \sample_sreg[6]_i_1_n_0 ;
  wire \sample_sreg[7]_i_2_n_0 ;
  wire [7:0]\sample_sreg_reg[7]_0 ;

  FDCE \debias_sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(p_1_out__0),
        .Q(\debias_sreg_reg_n_0_[0] ));
  FDCE \debias_sreg_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\debias_sreg_reg_n_0_[0] ),
        .Q(\debias_sreg_reg_n_0_[1] ));
  FDCE debias_state_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(debias_state0),
        .Q(debias_state));
  design_1_top_0_0_neoTRNG_cell \entropy_cell_gen[0].neoTRNG_cell_inst 
       (.Q(en_o),
        .clk(clk),
        .rstb(rstb),
        .sample_en(sample_en),
        .\sreg_reg[4]_0 (\entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[1]_0 (rnd_o));
  design_1_top_0_0_neoTRNG_cell__parameterized1 \entropy_cell_gen[1].neoTRNG_cell_inst 
       (.D(en_o),
        .Q(\entropy_cell_gen[1].neoTRNG_cell_inst_n_0 ),
        .clk(clk),
        .rstb(rstb),
        .\sreg_reg[6]_0 (\entropy_cell_gen[1].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[1]_0 (cell_rnd_1));
  design_1_top_0_0_neoTRNG_cell__parameterized3 \entropy_cell_gen[2].neoTRNG_cell_inst 
       (.D(\entropy_cell_gen[1].neoTRNG_cell_inst_n_0 ),
        .Q(cell_rnd_2),
        .clk(clk),
        .debias_state(debias_state),
        .debias_state0(debias_state0),
        .rstb(rstb),
        .\sync_reg[0]_0 (\entropy_cell_gen[1].neoTRNG_cell_inst_n_1 ));
  LUT3 #(
    .INIT(8'h96)) 
    p_1_out
       (.I0(cell_rnd_1),
        .I1(rnd_o),
        .I2(cell_rnd_2),
        .O(p_1_out__0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \sample_cnt[0]_i_1 
       (.I0(\sample_cnt_reg_n_0_[0] ),
        .I1(sample_en),
        .I2(Q),
        .O(\sample_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h0060)) 
    \sample_cnt[1]_i_1 
       (.I0(\sample_cnt_reg_n_0_[1] ),
        .I1(\sample_cnt_reg_n_0_[0] ),
        .I2(sample_en),
        .I3(Q),
        .O(\sample_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h00006A00)) 
    \sample_cnt[2]_i_1 
       (.I0(\sample_cnt_reg_n_0_[2] ),
        .I1(\sample_cnt_reg_n_0_[1] ),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(sample_en),
        .I4(Q),
        .O(\sample_cnt[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000006AAA0000)) 
    \sample_cnt[3]_i_1 
       (.I0(\sample_cnt_reg_n_0_[3] ),
        .I1(\sample_cnt_reg_n_0_[2] ),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(\sample_cnt_reg_n_0_[1] ),
        .I4(sample_en),
        .I5(Q),
        .O(\sample_cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    \sample_cnt[4]_i_1 
       (.I0(\sample_cnt_reg_n_0_[3] ),
        .I1(\sample_cnt_reg_n_0_[1] ),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(\sample_cnt_reg_n_0_[2] ),
        .I4(sample_en),
        .I5(Q),
        .O(\sample_cnt[4]_i_1_n_0 ));
  FDCE \sample_cnt_reg[0] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_cnt[0]_i_1_n_0 ),
        .Q(\sample_cnt_reg_n_0_[0] ));
  FDCE \sample_cnt_reg[1] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_cnt[1]_i_1_n_0 ),
        .Q(\sample_cnt_reg_n_0_[1] ));
  FDCE \sample_cnt_reg[2] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_cnt[2]_i_1_n_0 ),
        .Q(\sample_cnt_reg_n_0_[2] ));
  FDCE \sample_cnt_reg[3] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_cnt[3]_i_1_n_0 ),
        .Q(\sample_cnt_reg_n_0_[3] ));
  FDCE \sample_cnt_reg[4] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_cnt[4]_i_1_n_0 ),
        .Q(Q));
  FDCE sample_en_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sample_en_reg_0),
        .Q(sample_en));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h0060)) 
    \sample_sreg[0]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [7]),
        .I1(\debias_sreg_reg_n_0_[0] ),
        .I2(sample_en),
        .I3(Q),
        .O(\sample_sreg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h00009600)) 
    \sample_sreg[1]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [0]),
        .I1(\debias_sreg_reg_n_0_[0] ),
        .I2(\sample_sreg_reg[7]_0 [7]),
        .I3(sample_en),
        .I4(Q),
        .O(\sample_sreg[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00009600)) 
    \sample_sreg[2]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [1]),
        .I1(\debias_sreg_reg_n_0_[0] ),
        .I2(\sample_sreg_reg[7]_0 [7]),
        .I3(sample_en),
        .I4(Q),
        .O(\sample_sreg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[3]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [2]),
        .I1(sample_en),
        .I2(Q),
        .O(\sample_sreg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[4]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [3]),
        .I1(sample_en),
        .I2(Q),
        .O(\sample_sreg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[5]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [4]),
        .I1(sample_en),
        .I2(Q),
        .O(\sample_sreg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[6]_i_1 
       (.I0(\sample_sreg_reg[7]_0 [5]),
        .I1(sample_en),
        .I2(Q),
        .O(\sample_sreg[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hDFFDDDDD)) 
    \sample_sreg[7]_i_1 
       (.I0(sample_en),
        .I1(Q),
        .I2(\debias_sreg_reg_n_0_[0] ),
        .I3(\debias_sreg_reg_n_0_[1] ),
        .I4(debias_state),
        .O(sample_sreg));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[7]_i_2 
       (.I0(\sample_sreg_reg[7]_0 [6]),
        .I1(sample_en),
        .I2(Q),
        .O(\sample_sreg[7]_i_2_n_0 ));
  FDCE \sample_sreg_reg[0] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_sreg[0]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [0]));
  FDCE \sample_sreg_reg[1] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_sreg[1]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [1]));
  FDCE \sample_sreg_reg[2] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_sreg[2]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [2]));
  FDCE \sample_sreg_reg[3] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_sreg[3]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [3]));
  FDCE \sample_sreg_reg[4] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_sreg[4]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [4]));
  FDCE \sample_sreg_reg[5] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_sreg[5]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [5]));
  FDCE \sample_sreg_reg[6] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_sreg[6]_i_1_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [6]));
  FDCE \sample_sreg_reg[7] 
       (.C(clk),
        .CE(sample_sreg),
        .CLR(rstb),
        .D(\sample_sreg[7]_i_2_n_0 ),
        .Q(\sample_sreg_reg[7]_0 [7]));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module design_1_top_0_0_neoTRNG_cell
   (Q,
    \sreg_reg[4]_0 ,
    \sync_reg[1]_0 ,
    sample_en,
    clk,
    rstb);
  output [0:0]Q;
  output \sreg_reg[4]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input sample_en;
  input clk;
  input rstb;

  wire [0:0]Q;
  wire clk;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_2;
  wire inv_out_3;
  wire inv_out_4;
  wire [4:0]latch;
  wire \ring_osc_gen[0].latch_reg[0]_i_2_n_0 ;
  wire rstb;
  wire sample_en;
  wire [3:0]sreg;
  wire \sreg_reg[4]_0 ;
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
       (.I0(latch[4]),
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
        .O(\sreg_reg[4]_0 ));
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
        .G(Q),
        .GE(1'b1),
        .Q(latch[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1 
       (.I0(latch[3]),
        .O(inv_out_4));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(sample_en),
        .Q(sreg[0]));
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
        .Q(Q));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(latch[4]),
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
    \sreg_reg[6]_0 ,
    \sync_reg[1]_0 ,
    \sync_reg[0]_0 ,
    clk,
    rstb,
    D);
  output [0:0]Q;
  output \sreg_reg[6]_0 ;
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
  wire inv_out_2;
  wire inv_out_3;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire [6:0]latch;
  wire rstb;
  wire [5:0]sreg;
  wire \sreg_reg[6]_0 ;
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
       (.I0(latch[6]),
        .O(inv_out_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_2__1 
       (.I0(Q),
        .O(\sreg_reg[6]_0 ));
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
    \ring_osc_gen[5].latch_reg[5]_i_1 
       (.I0(latch[4]),
        .O(inv_out_5));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[6].latch_reg[6] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_6),
        .G(Q),
        .GE(1'b1),
        .Q(latch[6]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1 
       (.I0(latch[5]),
        .O(inv_out_6));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(D),
        .Q(sreg[0]));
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
        .Q(Q));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(latch[6]),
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
   (debias_state0,
    Q,
    \sync_reg[0]_0 ,
    debias_state,
    clk,
    rstb,
    D);
  output debias_state0;
  output [0:0]Q;
  input \sync_reg[0]_0 ;
  input debias_state;
  input clk;
  input rstb;
  input [0:0]D;

  wire [0:0]D;
  wire [0:0]Q;
  wire cell_en_out_2;
  wire clk;
  wire debias_state;
  wire debias_state0;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_2;
  wire inv_out_3;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire [8:0]latch;
  wire rstb;
  wire [7:0]sreg;
  wire \sync_reg[0]_0 ;
  wire \sync_reg_n_0_[0] ;

  LUT2 #(
    .INIT(4'h2)) 
    debias_state_i_1
       (.I0(cell_en_out_2),
        .I1(debias_state),
        .O(debias_state0));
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
       (.I0(latch[8]),
        .O(inv_out_0));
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
    \ring_osc_gen[7].latch_reg[7]_i_1 
       (.I0(latch[6]),
        .O(inv_out_7));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[8].latch_reg[8] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_8),
        .G(cell_en_out_2),
        .GE(1'b1),
        .Q(latch[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1 
       (.I0(latch[7]),
        .O(inv_out_8));
  FDCE \sreg_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(D),
        .Q(sreg[0]));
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
        .Q(cell_en_out_2));
  FDCE \sync_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(latch[8]),
        .Q(\sync_reg_n_0_[0] ));
  FDCE \sync_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rstb),
        .D(\sync_reg_n_0_[0] ),
        .Q(Q));
endmodule

(* NUM_CELLS = "3" *) (* NUM_INV_START = "5" *) (* ORIG_REF_NAME = "top" *) 
(* SIM_MODE = "1'b0" *) 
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
  wire [12:0]bram_addrb;
  wire [31:0]bram_dinb;
  wire bram_enb;
  wire bram_full;
  wire [3:0]bram_web;
  wire bridge_inst_n_1;
  wire bridge_inst_n_3;
  wire clk;
  wire [31:0]dina;
  wire [31:0]douta;
  wire ena;
  wire enable_trng;
  wire [7:7]neo_data_out;
  wire neo_valid;
  wire reset_n;
  wire rsta_busy;
  wire rstb_busy;
  wire [6:0]sample_sreg;
  wire [3:0]wea;
  wire [31:0]NLW_bram_inst_doutb_UNCONNECTED;

  (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
  design_1_top_0_0_blk_mem_gen_0 bram_inst
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,bram_addrb}),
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
        .\addrb_reg[12]_0 (bram_addrb),
        .clk(clk),
        .\dinb_reg[31]_0 (bram_dinb),
        .\dinb_reg[31]_1 ({neo_data_out,sample_sreg}),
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
        .\sample_sreg_reg[7]_0 ({neo_data_out,sample_sreg}));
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
