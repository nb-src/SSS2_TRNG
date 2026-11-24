// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Fri Nov 29 12:04:39 2024
// Host        : AbishPC running 64-bit Ubuntu 22.04.4 LTS
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               /home/abish/project_2/project_1test/project_1test.sim/sim_1/synth/timing/xsim/neoTRNG_tb_time_synth.v
// Design      : neoTRNG
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* NUM_CELLS = "3" *) (* NUM_INV_START = "5" *) (* SIM_MODE = "FALSE" *) 
(* NotValidForBitStream *)
module neoTRNG
   (clk_i,
    rstn_i,
    enable_i,
    valid_o,
    data_o);
  input clk_i;
  input rstn_i;
  input enable_i;
  output valid_o;
  output [7:0]data_o;

  wire cell_rnd_2;
  wire clk_i;
  wire clk_i_IBUF;
  wire clk_i_IBUF_BUFG;
  wire [7:0]data_o;
  wire [7:0]data_o_OBUF;
  wire \debias_sreg_reg_n_0_[0] ;
  wire \debias_sreg_reg_n_0_[1] ;
  wire debias_state;
  wire debias_state0;
  wire en_i;
  wire en_o;
  wire enable_i;
  wire enable_i_IBUF;
  wire \entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ;
  wire \entropy_cell_gen[1].neoTRNG_cell_inst_n_2 ;
  wire \entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ;
  wire [0:0]p_1_out;
  wire rnd_o;
  wire rstn_i;
  wire rstn_i_IBUF;
  wire \sample_cnt[0]_i_1_n_0 ;
  wire \sample_cnt[1]_i_1_n_0 ;
  wire \sample_cnt[2]_i_1_n_0 ;
  wire \sample_cnt[3]_i_1_n_0 ;
  wire \sample_cnt[4]_i_1_n_0 ;
  wire \sample_cnt[4]_i_2_n_0 ;
  wire \sample_cnt[5]_i_1_n_0 ;
  wire \sample_cnt[6]_i_1_n_0 ;
  wire \sample_cnt[6]_i_2_n_0 ;
  wire \sample_cnt_reg_n_0_[0] ;
  wire \sample_cnt_reg_n_0_[1] ;
  wire \sample_cnt_reg_n_0_[2] ;
  wire \sample_cnt_reg_n_0_[3] ;
  wire \sample_cnt_reg_n_0_[4] ;
  wire \sample_cnt_reg_n_0_[5] ;
  wire sample_en;
  wire sample_sreg;
  wire \sample_sreg[0]_i_1_n_0 ;
  wire \sample_sreg[1]_i_1_n_0 ;
  wire \sample_sreg[2]_i_1_n_0 ;
  wire \sample_sreg[3]_i_1_n_0 ;
  wire \sample_sreg[4]_i_1_n_0 ;
  wire \sample_sreg[5]_i_1_n_0 ;
  wire \sample_sreg[6]_i_1_n_0 ;
  wire \sample_sreg[7]_i_2_n_0 ;
  wire valid_o;
  wire valid_o_OBUF;

initial begin
 $sdf_annotate("neoTRNG_tb_time_synth.sdf",,,,"tool_control");
end
  BUFG clk_i_IBUF_BUFG_inst
       (.I(clk_i_IBUF),
        .O(clk_i_IBUF_BUFG));
  IBUF #(
    .CCIO_EN("TRUE")) 
    clk_i_IBUF_inst
       (.I(clk_i),
        .O(clk_i_IBUF));
  OBUF \data_o_OBUF[0]_inst 
       (.I(data_o_OBUF[0]),
        .O(data_o[0]));
  OBUF \data_o_OBUF[1]_inst 
       (.I(data_o_OBUF[1]),
        .O(data_o[1]));
  OBUF \data_o_OBUF[2]_inst 
       (.I(data_o_OBUF[2]),
        .O(data_o[2]));
  OBUF \data_o_OBUF[3]_inst 
       (.I(data_o_OBUF[3]),
        .O(data_o[3]));
  OBUF \data_o_OBUF[4]_inst 
       (.I(data_o_OBUF[4]),
        .O(data_o[4]));
  OBUF \data_o_OBUF[5]_inst 
       (.I(data_o_OBUF[5]),
        .O(data_o[5]));
  OBUF \data_o_OBUF[6]_inst 
       (.I(data_o_OBUF[6]),
        .O(data_o[6]));
  OBUF \data_o_OBUF[7]_inst 
       (.I(data_o_OBUF[7]),
        .O(data_o[7]));
  FDCE #(
    .INIT(1'b0)) 
    \debias_sreg_reg[0] 
       (.C(clk_i_IBUF_BUFG),
        .CE(1'b1),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(p_1_out),
        .Q(\debias_sreg_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \debias_sreg_reg[1] 
       (.C(clk_i_IBUF_BUFG),
        .CE(1'b1),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\debias_sreg_reg_n_0_[0] ),
        .Q(\debias_sreg_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    debias_state_reg
       (.C(clk_i_IBUF_BUFG),
        .CE(1'b1),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(debias_state0),
        .Q(debias_state));
  IBUF #(
    .CCIO_EN("TRUE")) 
    enable_i_IBUF_inst
       (.I(enable_i),
        .O(enable_i_IBUF));
  neoTRNG_cell \entropy_cell_gen[0].neoTRNG_cell_inst 
       (.CLK(clk_i_IBUF_BUFG),
        .Q(en_o),
        .sample_en(sample_en),
        .\sreg_reg[0]_0 (\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .\sreg_reg[4]_0 (\entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ),
        .\sync_reg[1]_0 (rnd_o));
  neoTRNG_cell__parameterized1 \entropy_cell_gen[1].neoTRNG_cell_inst 
       (.CLK(clk_i_IBUF_BUFG),
        .D(p_1_out),
        .Q(en_i),
        .\debias_sreg_reg[0] (rnd_o),
        .\debias_sreg_reg[0]_0 (cell_rnd_2),
        .\sreg_reg[0]_0 (\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .\sreg_reg[0]_1 (en_o),
        .\sreg_reg[6]_0 (\entropy_cell_gen[1].neoTRNG_cell_inst_n_2 ),
        .\sync_reg[0]_0 (\entropy_cell_gen[0].neoTRNG_cell_inst_n_1 ));
  neoTRNG_cell__parameterized3 \entropy_cell_gen[2].neoTRNG_cell_inst 
       (.CLK(clk_i_IBUF_BUFG),
        .D(en_i),
        .Q(cell_rnd_2),
        .debias_state(debias_state),
        .debias_state0(debias_state0),
        .rstn_i(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .rstn_i_IBUF(rstn_i_IBUF),
        .\sync_reg[0]_0 (\entropy_cell_gen[1].neoTRNG_cell_inst_n_2 ));
  IBUF #(
    .CCIO_EN("TRUE")) 
    rstn_i_IBUF_inst
       (.I(rstn_i),
        .O(rstn_i_IBUF));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \sample_cnt[0]_i_1 
       (.I0(\sample_cnt_reg_n_0_[0] ),
        .I1(sample_en),
        .I2(valid_o_OBUF),
        .O(\sample_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h0060)) 
    \sample_cnt[1]_i_1 
       (.I0(\sample_cnt_reg_n_0_[1] ),
        .I1(\sample_cnt_reg_n_0_[0] ),
        .I2(sample_en),
        .I3(valid_o_OBUF),
        .O(\sample_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00006A00)) 
    \sample_cnt[2]_i_1 
       (.I0(\sample_cnt_reg_n_0_[2] ),
        .I1(\sample_cnt_reg_n_0_[1] ),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(sample_en),
        .I4(valid_o_OBUF),
        .O(\sample_cnt[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000006AAA0000)) 
    \sample_cnt[3]_i_1 
       (.I0(\sample_cnt_reg_n_0_[3] ),
        .I1(\sample_cnt_reg_n_0_[2] ),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(\sample_cnt_reg_n_0_[1] ),
        .I4(sample_en),
        .I5(valid_o_OBUF),
        .O(\sample_cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000006AAAAAAA)) 
    \sample_cnt[4]_i_1 
       (.I0(\sample_cnt_reg_n_0_[4] ),
        .I1(\sample_cnt_reg_n_0_[3] ),
        .I2(\sample_cnt_reg_n_0_[1] ),
        .I3(\sample_cnt_reg_n_0_[0] ),
        .I4(\sample_cnt_reg_n_0_[2] ),
        .I5(\sample_cnt[4]_i_2_n_0 ),
        .O(\sample_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \sample_cnt[4]_i_2 
       (.I0(valid_o_OBUF),
        .I1(sample_en),
        .O(\sample_cnt[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0060)) 
    \sample_cnt[5]_i_1 
       (.I0(\sample_cnt_reg_n_0_[5] ),
        .I1(\sample_cnt[6]_i_2_n_0 ),
        .I2(sample_en),
        .I3(valid_o_OBUF),
        .O(\sample_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    \sample_cnt[6]_i_1 
       (.I0(\sample_cnt_reg_n_0_[5] ),
        .I1(\sample_cnt[6]_i_2_n_0 ),
        .I2(sample_en),
        .I3(valid_o_OBUF),
        .O(\sample_cnt[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \sample_cnt[6]_i_2 
       (.I0(\sample_cnt_reg_n_0_[4] ),
        .I1(\sample_cnt_reg_n_0_[2] ),
        .I2(\sample_cnt_reg_n_0_[0] ),
        .I3(\sample_cnt_reg_n_0_[1] ),
        .I4(\sample_cnt_reg_n_0_[3] ),
        .O(\sample_cnt[6]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \sample_cnt_reg[0] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_cnt[0]_i_1_n_0 ),
        .Q(\sample_cnt_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \sample_cnt_reg[1] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_cnt[1]_i_1_n_0 ),
        .Q(\sample_cnt_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \sample_cnt_reg[2] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_cnt[2]_i_1_n_0 ),
        .Q(\sample_cnt_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \sample_cnt_reg[3] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_cnt[3]_i_1_n_0 ),
        .Q(\sample_cnt_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \sample_cnt_reg[4] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_cnt[4]_i_1_n_0 ),
        .Q(\sample_cnt_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \sample_cnt_reg[5] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_cnt[5]_i_1_n_0 ),
        .Q(\sample_cnt_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \sample_cnt_reg[6] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_cnt[6]_i_1_n_0 ),
        .Q(valid_o_OBUF));
  FDCE #(
    .INIT(1'b0)) 
    sample_en_reg
       (.C(clk_i_IBUF_BUFG),
        .CE(1'b1),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(enable_i_IBUF),
        .Q(sample_en));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0060)) 
    \sample_sreg[0]_i_1 
       (.I0(data_o_OBUF[7]),
        .I1(\debias_sreg_reg_n_0_[0] ),
        .I2(sample_en),
        .I3(valid_o_OBUF),
        .O(\sample_sreg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[1]_i_1 
       (.I0(data_o_OBUF[0]),
        .I1(sample_en),
        .I2(valid_o_OBUF),
        .O(\sample_sreg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[2]_i_1 
       (.I0(data_o_OBUF[1]),
        .I1(sample_en),
        .I2(valid_o_OBUF),
        .O(\sample_sreg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[3]_i_1 
       (.I0(data_o_OBUF[2]),
        .I1(sample_en),
        .I2(valid_o_OBUF),
        .O(\sample_sreg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[4]_i_1 
       (.I0(data_o_OBUF[3]),
        .I1(sample_en),
        .I2(valid_o_OBUF),
        .O(\sample_sreg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[5]_i_1 
       (.I0(data_o_OBUF[4]),
        .I1(sample_en),
        .I2(valid_o_OBUF),
        .O(\sample_sreg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[6]_i_1 
       (.I0(data_o_OBUF[5]),
        .I1(sample_en),
        .I2(valid_o_OBUF),
        .O(\sample_sreg[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF60FF)) 
    \sample_sreg[7]_i_1 
       (.I0(\debias_sreg_reg_n_0_[0] ),
        .I1(\debias_sreg_reg_n_0_[1] ),
        .I2(debias_state),
        .I3(sample_en),
        .I4(valid_o_OBUF),
        .O(sample_sreg));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h08)) 
    \sample_sreg[7]_i_2 
       (.I0(data_o_OBUF[6]),
        .I1(sample_en),
        .I2(valid_o_OBUF),
        .O(\sample_sreg[7]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \sample_sreg_reg[0] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_sreg[0]_i_1_n_0 ),
        .Q(data_o_OBUF[0]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_sreg_reg[1] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_sreg[1]_i_1_n_0 ),
        .Q(data_o_OBUF[1]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_sreg_reg[2] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_sreg[2]_i_1_n_0 ),
        .Q(data_o_OBUF[2]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_sreg_reg[3] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_sreg[3]_i_1_n_0 ),
        .Q(data_o_OBUF[3]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_sreg_reg[4] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_sreg[4]_i_1_n_0 ),
        .Q(data_o_OBUF[4]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_sreg_reg[5] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_sreg[5]_i_1_n_0 ),
        .Q(data_o_OBUF[5]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_sreg_reg[6] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_sreg[6]_i_1_n_0 ),
        .Q(data_o_OBUF[6]));
  FDCE #(
    .INIT(1'b0)) 
    \sample_sreg_reg[7] 
       (.C(clk_i_IBUF_BUFG),
        .CE(sample_sreg),
        .CLR(\entropy_cell_gen[2].neoTRNG_cell_inst_n_1 ),
        .D(\sample_sreg[7]_i_2_n_0 ),
        .Q(data_o_OBUF[7]));
  OBUF valid_o_OBUF_inst
       (.I(valid_o_OBUF),
        .O(valid_o));
endmodule

module neoTRNG_cell
   (Q,
    \sreg_reg[4]_0 ,
    \sync_reg[1]_0 ,
    sample_en,
    CLK,
    \sreg_reg[0]_0 );
  output [0:0]Q;
  output \sreg_reg[4]_0 ;
  output [0:0]\sync_reg[1]_0 ;
  input sample_en;
  input CLK;
  input \sreg_reg[0]_0 ;

  wire CLK;
  wire [0:0]Q;
  wire inv_in_0;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_2;
  wire inv_out_3;
  wire inv_out_4;
  wire p_0_in;
  wire \ring_osc_gen[0].latch_reg[0]_i_2_n_0 ;
  wire \ring_osc_gen[0].latch_reg_n_0_[0] ;
  wire \ring_osc_gen[1].latch_reg_n_0_[1] ;
  wire \ring_osc_gen[2].latch_reg_n_0_[2] ;
  wire sample_en;
  wire [3:0]sreg;
  wire \sreg_reg[0]_0 ;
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
        .Q(\ring_osc_gen[0].latch_reg_n_0_[0] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1 
       (.I0(inv_in_0),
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
        .Q(\ring_osc_gen[1].latch_reg_n_0_[1] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1 
       (.I0(\ring_osc_gen[0].latch_reg_n_0_[0] ),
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
        .Q(\ring_osc_gen[2].latch_reg_n_0_[2] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1 
       (.I0(\ring_osc_gen[1].latch_reg_n_0_[1] ),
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
        .Q(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1 
       (.I0(\ring_osc_gen[2].latch_reg_n_0_[2] ),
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
        .Q(inv_in_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1 
       (.I0(p_0_in),
        .O(inv_out_4));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sample_en),
        .Q(sreg[0]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sreg[3]),
        .Q(Q));
  FDCE #(
    .INIT(1'b0)) 
    \sync_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(inv_in_0),
        .Q(\sync_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \sync_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(\sync_reg[1]_0 ));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module neoTRNG_cell__parameterized1
   (Q,
    D,
    \sreg_reg[6]_0 ,
    \sync_reg[0]_0 ,
    \debias_sreg_reg[0] ,
    \debias_sreg_reg[0]_0 ,
    CLK,
    \sreg_reg[0]_0 ,
    \sreg_reg[0]_1 );
  output [0:0]Q;
  output [0:0]D;
  output \sreg_reg[6]_0 ;
  input \sync_reg[0]_0 ;
  input [0:0]\debias_sreg_reg[0] ;
  input [0:0]\debias_sreg_reg[0]_0 ;
  input CLK;
  input \sreg_reg[0]_0 ;
  input [0:0]\sreg_reg[0]_1 ;

  wire CLK;
  wire [0:0]D;
  wire [0:0]Q;
  wire cell_rnd_1;
  wire [0:0]\debias_sreg_reg[0] ;
  wire [0:0]\debias_sreg_reg[0]_0 ;
  wire inv_in_0;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_2;
  wire inv_out_3;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire p_0_in;
  wire \ring_osc_gen[0].latch_reg_n_0_[0] ;
  wire \ring_osc_gen[1].latch_reg_n_0_[1] ;
  wire \ring_osc_gen[2].latch_reg_n_0_[2] ;
  wire \ring_osc_gen[3].latch_reg_n_0_[3] ;
  wire \ring_osc_gen[4].latch_reg_n_0_[4] ;
  wire [5:0]sreg;
  wire \sreg_reg[0]_0 ;
  wire [0:0]\sreg_reg[0]_1 ;
  wire \sreg_reg[6]_0 ;
  wire \sync_reg[0]_0 ;
  wire \sync_reg_n_0_[0] ;

  LUT3 #(
    .INIT(8'h96)) 
    \debias_sreg[0]_i_1 
       (.I0(cell_rnd_1),
        .I1(\debias_sreg_reg[0] ),
        .I2(\debias_sreg_reg[0]_0 ),
        .O(D));
  (* XILINX_LEGACY_PRIM = "LDC" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE" *) 
  LDCE #(
    .INIT(1'b0)) 
    \ring_osc_gen[0].latch_reg[0] 
       (.CLR(\sync_reg[0]_0 ),
        .D(inv_out_0),
        .G(sreg[0]),
        .GE(1'b1),
        .Q(\ring_osc_gen[0].latch_reg_n_0_[0] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__0 
       (.I0(inv_in_0),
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
        .Q(\ring_osc_gen[1].latch_reg_n_0_[1] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__0 
       (.I0(\ring_osc_gen[0].latch_reg_n_0_[0] ),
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
        .Q(\ring_osc_gen[2].latch_reg_n_0_[2] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__0 
       (.I0(\ring_osc_gen[1].latch_reg_n_0_[1] ),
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
        .Q(\ring_osc_gen[3].latch_reg_n_0_[3] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__0 
       (.I0(\ring_osc_gen[2].latch_reg_n_0_[2] ),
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
        .Q(\ring_osc_gen[4].latch_reg_n_0_[4] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__0 
       (.I0(\ring_osc_gen[3].latch_reg_n_0_[3] ),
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
        .Q(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1 
       (.I0(\ring_osc_gen[4].latch_reg_n_0_[4] ),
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
        .Q(inv_in_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1 
       (.I0(p_0_in),
        .O(inv_out_6));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(\sreg_reg[0]_1 ),
        .Q(sreg[0]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(sreg[5]),
        .Q(Q));
  FDCE #(
    .INIT(1'b0)) 
    \sync_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(inv_in_0),
        .Q(\sync_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \sync_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(\sreg_reg[0]_0 ),
        .D(\sync_reg_n_0_[0] ),
        .Q(cell_rnd_1));
endmodule

(* ORIG_REF_NAME = "neoTRNG_cell" *) 
module neoTRNG_cell__parameterized3
   (debias_state0,
    rstn_i,
    Q,
    \sync_reg[0]_0 ,
    debias_state,
    rstn_i_IBUF,
    CLK,
    D);
  output debias_state0;
  output rstn_i;
  output [0:0]Q;
  input \sync_reg[0]_0 ;
  input debias_state;
  input rstn_i_IBUF;
  input CLK;
  input [0:0]D;

  wire CLK;
  wire [0:0]D;
  wire [0:0]Q;
  wire cell_en_out_2;
  wire debias_state;
  wire debias_state0;
  wire inv_in_0;
  wire inv_out_0;
  wire inv_out_1;
  wire inv_out_2;
  wire inv_out_3;
  wire inv_out_4;
  wire inv_out_5;
  wire inv_out_6;
  wire inv_out_7;
  wire inv_out_8;
  wire p_0_in;
  wire \ring_osc_gen[0].latch_reg_n_0_[0] ;
  wire \ring_osc_gen[1].latch_reg_n_0_[1] ;
  wire \ring_osc_gen[2].latch_reg_n_0_[2] ;
  wire \ring_osc_gen[3].latch_reg_n_0_[3] ;
  wire \ring_osc_gen[4].latch_reg_n_0_[4] ;
  wire \ring_osc_gen[5].latch_reg_n_0_[5] ;
  wire \ring_osc_gen[6].latch_reg_n_0_[6] ;
  wire rstn_i;
  wire rstn_i_IBUF;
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
        .Q(\ring_osc_gen[0].latch_reg_n_0_[0] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[0].latch_reg[0]_i_1__1 
       (.I0(inv_in_0),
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
        .Q(\ring_osc_gen[1].latch_reg_n_0_[1] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[1].latch_reg[1]_i_1__1 
       (.I0(\ring_osc_gen[0].latch_reg_n_0_[0] ),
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
        .Q(\ring_osc_gen[2].latch_reg_n_0_[2] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[2].latch_reg[2]_i_1__1 
       (.I0(\ring_osc_gen[1].latch_reg_n_0_[1] ),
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
        .Q(\ring_osc_gen[3].latch_reg_n_0_[3] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[3].latch_reg[3]_i_1__1 
       (.I0(\ring_osc_gen[2].latch_reg_n_0_[2] ),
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
        .Q(\ring_osc_gen[4].latch_reg_n_0_[4] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[4].latch_reg[4]_i_1__1 
       (.I0(\ring_osc_gen[3].latch_reg_n_0_[3] ),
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
        .Q(\ring_osc_gen[5].latch_reg_n_0_[5] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[5].latch_reg[5]_i_1__0 
       (.I0(\ring_osc_gen[4].latch_reg_n_0_[4] ),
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
        .Q(\ring_osc_gen[6].latch_reg_n_0_[6] ));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[6].latch_reg[6]_i_1__0 
       (.I0(\ring_osc_gen[5].latch_reg_n_0_[5] ),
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
        .Q(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[7].latch_reg[7]_i_1 
       (.I0(\ring_osc_gen[6].latch_reg_n_0_[6] ),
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
        .Q(inv_in_0));
  LUT1 #(
    .INIT(2'h1)) 
    \ring_osc_gen[8].latch_reg[8]_i_1 
       (.I0(p_0_in),
        .O(inv_out_8));
  LUT1 #(
    .INIT(2'h1)) 
    sample_en_i_1
       (.I0(rstn_i_IBUF),
        .O(rstn_i));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(D),
        .Q(sreg[0]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(sreg[0]),
        .Q(sreg[1]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(sreg[1]),
        .Q(sreg[2]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(sreg[2]),
        .Q(sreg[3]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(sreg[3]),
        .Q(sreg[4]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(sreg[4]),
        .Q(sreg[5]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(sreg[5]),
        .Q(sreg[6]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(sreg[6]),
        .Q(sreg[7]));
  FDCE #(
    .INIT(1'b0)) 
    \sreg_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(sreg[7]),
        .Q(cell_en_out_2));
  FDCE #(
    .INIT(1'b0)) 
    \sync_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(inv_in_0),
        .Q(\sync_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \sync_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .CLR(rstn_i),
        .D(\sync_reg_n_0_[0] ),
        .Q(Q));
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
