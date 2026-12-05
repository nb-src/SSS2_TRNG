// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Sat Nov 28 12:31:29 2026
// Host        : Victor running 64-bit unknown
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB RST" *) input rstb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [31:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;
  output rsta_busy;
  output rstb_busy;

  wire [31:0]addra;
  wire [31:0]addrb;
  wire clka;
  wire clkb;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire enb;
  wire rsta;
  wire rsta_busy;
  wire rstb;
  wire rstb_busy;
  wire [3:0]wea;
  wire [3:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "32" *) 
  (* C_ADDRB_WIDTH = "32" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "1" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "1" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     5.9299 mW" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "1" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "1" *) 
  (* C_HAS_RSTB = "1" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "blk_mem_gen_0.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "2" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "1024" *) 
  (* C_READ_DEPTH_B = "1024" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "1" *) 
  (* C_USE_BYTE_WEB = "1" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "4" *) 
  (* C_WEB_WIDTH = "4" *) 
  (* C_WRITE_DEPTH_A = "1024" *) 
  (* C_WRITE_DEPTH_B = "1024" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_5 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[11:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addrb[11:2],1'b0,1'b0}),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(rsta),
        .rsta_busy(rsta_busy),
        .rstb(rstb),
        .rstb_busy(rstb_busy),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[31:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(web));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VHPlDkoDlWlBfBMvPBmGYmaek3s9hXXhjF28kllYPnaNm3TSnzzpXHWHc8Ye9/2L2yiQfJ1hTWou
Ia/zeQ8h9/dtr6QB5YkyW4wlb/LbMgXb+DGIXPSllNl0IMsRQIcQDbcQm1bO/nlhb+2pjxiuaQrl
DbvxoDwPs7z3LunRxsg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lmIhoX8hXuc7tNV1sXY1K2/gXL7Y7Hq73qQF7+x03UWWTRd3uhGmVQtOMVbhIW+66UkWUHiD26zL
fzqGor8bgSNGpSFyS11k4TwLQT4OfAMGO8C9Qmmh4+VENBnpS9TW+wHzCv8oUwht7xYtYRZvOvYK
F3fMppz2sBkUd1lciw98ZE/UmNkhqBuMfIYF43j45DEJ55PBhOZNg91Ls4v3qBHyBAaYPFFoMry3
d5Fw1PZyFQSEOSSpwgyds2aN0g6oIwl7zm0LJrM9VDAOxBUE50hk+oHr4jj8J8UhHQJnlEHm1Idm
rvxKygNKRvfSpa90NYxZJFYgqnrMYg+19+9aZA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VkyCjO2onoeZWEoYQ/4ue7X5mkHyTYVW9xjdoTsGS4GdP/Q64VaCZL/jr6R8DVDXPMnH7tRMrDpo
jpYBnyzSgOkfgqM+96ioC2fDyAaG4gYgGLmrBR6qK3/mxXwAZZX+GJ9R/eWXkc9h8xN+gsSSX6/M
jIQCgeT6q7PB4dWT6KY=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iub91V+TnhVlZCSLu6iKmFjix71y6/l83OPTs8uewWvkE7WcqYxEKi9fonXEkzAtWzuKwEUqnOlN
VBsNJqPUdKcd22q523mrdt89mpdosWD+hvZdO7ELhJniY5u9h49FFkubpN2JiUTcIcKEYxVNlds4
wyvaYUqbPVH5v2ooJwDdimS4GVn9HerCOgPwfshvQDNlMTxLcYju4v8BHMc5Rub9Q/ihvpQU74v2
ouZ9XIwA+C6pBLwvaqS8jE7HXOokgqJilaX/W/t+KEgiFry/txRTMU9WMD7tCN7lcfjCydmS3Lq+
3u6Hsr0S8BwNjcaDpZDnBTygUJd4JSqREnk33w==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U46EWFmKmpZGaWfyL+dokyQtJtaOYsa7HCW/+fdtw9/yHKTWFpmqKBZngBj5rPkNhtTDDCJkqsYj
tUXg1j4tgIBaCQn9B0q/aG+B3gPLrudp9hLL25mVbsfiTzdekiV2hJMmhuMoavKKPJHC6zyW7kZi
80er82OQy8h+Df/fe6TRjH9xEt3/b80tRKUMbxkLfnnkAyyf1KfOhB6/uyI4mwXuQR+DsAbzybKR
YtXpOiW72tGrXTFlzcwbHamWZefqsilVpBw6V5dh33vYKGx50xwWpj76maAkpQrOpB7zufeldJe4
W1UOEN84AZdRTLkVSxamWo/wp8nP9fiGS/ItRw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qczgIJYpE/SzErzK7eWJBGcDFEzDLm8cKbwJbPXuM6YnJxx44W+E60R3war7K2QGFAkOoCDUtDC7
SghJGF32btaDLzeKm0tQ669sBtQmMIaBrlt7I9QBkNM8zN9GL92qxNC9o3UVWMOYy5BmH8nUPgcE
O6lRubeltlrTuDe7UJQ2nEPHcXjpUJJ8dxktyW+LovBy1OxW8g4GRAsmEJsoOEg0HuDdWcc4IshJ
PvwPJ7LblELAKsdkSt65y9VaklaEm7MlH4ImlgIa74TgRmutLUbWxM1QYhGE5rAzFhGU5i3RJOdx
L3N7GGGvLMW2z9NSHbIFX+/eNII9fNJ9nZbgLA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ti1NUgDv8YPk90APMwfu/mRr38QYwAxZfv0T6zQ89YS55t2EquEGVqrEafYX6rTydLOw8le1Oucv
f2oERpSSSTih/ScZneSZmuPE/Zh2BU1Ajv0j+/+0uEWXU+5lLPbDJjnapTmJXih1MYPf0SHpZZmE
BKj2IEBI9MPZlh6bxpa5BWJnyPdAvHf+UNaMXU9+pmbtrzUVebql4mFJu45Z3+ehmFY4FBW3zXMF
44C4TlHACLwL3vHVMCVfeKhgdVDbpE+/IFhTStz7mZ9h9RKGanQcs6YDVM1R+2RKA1QT1fX4FiQc
1V+FGmrm1ujxmFGXwpfNKByVlfCY0oWhRJCYYQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
HuEXFK0NXt09xU2yxxjng1OLsT+ZEM4EhqBgpr9D2ljw2vDaMBrqEsRQTc2B9soDq3ewDduHJXBd
OGYxkPnoN6LhjULtB2nTgjcH6NxA4puZ1ZNcndDndVBo8rTW5W1OqHq6InAG0CqPpTIkuqz3ECPl
EysI++MCDfH6tIzlekxJFIJ1McJsTq5rFuLzMMcrmkBxgcayDpOcCFuzZzCczxmt/cCCIKmDybwT
OQXmOcLJoYLP4sFu6R9c6xO8i6p++crv2N3eIxZHKbek9xBBZqQM9EYuEtsbkqAs9XZpa16i5njR
BDFxTKcP6r7JgFALJE89AZhBbate5JXWp0v4ECZD18aEL17CipwcWPutNMdG1apzSPP5y59n7rMG
yxBPz1gKHc3Emkl4WcO0hjICxqmO6dMXoY8JvBSf6ry2l0sH9Ihr3Bq5WWmlhPHnoaNr5jl//vNe
KfToWtn97eoVSt1LnmXXnSpdigbHr0UIg8AdkpdkuNRaWdVicDdgSo49

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mokwst2bn6UxD6V9UdIgCIG1QQ/d0FiJqYGOTI2eHPV6YElaLjnJ8DnQmZnGS95o3x93FDOoa58C
RwYsX1fVoVtXkj1LuZq0k7q9vEe4T8xMjpkeYtIHY9k0Xhy1Lq/xRlfzGAf9fvf9e+f4r7aR/Sb/
uCZxxugG5niTwLENY1n3NthYL0jvo8Fmdw4Qg0nTCGWlVCws+09K0g9/lx6I9EcuHHemcHO3fOZG
lMc4NaPNozKwnyDMoWUkwiVxyFEPFaQLNYqzjvR+CqrWfhFLo96JWhL+eaDoNuZoBVYQtNH5ZwBL
BoO27Pw10lgcReGlZBz3BLO7T4ddynCx0+eSnw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PiP7AjOQqqouyQMoBQqgWIDhUSViq94rIvGiIJ/UKMDspM/yXw1caE8AhWHTjYckC4yLpPAz5P6s
1Z6flzDPrzVwg4e59X2cc4IMCHhedna0rDO804njcc6amRDTeLsMLTkWfvomB4xwszm2AgT+PRnB
WHd09ZUDVFjiBXT+Oa9AicgGJHrX3w823yBPuAa704kje/SzgtiDpcTU1eLmLhLW7LpEd9KIHd9s
ER7Uk9Orws0Kq9PMTqMX4hMn5K5mFakOeOURiEbUjdv5RiIJ2g/PlQXSItM8fHsBTQa6fOaJwQTI
vHwK3a8ZBHpfT1YH+n7wNiNUZwD4SFXm1QVx4g==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ul5ZfTHJwMctaNhYRortUZizYMPYRef7uYqPSuMkxsArnxI/cjGh+KRMwzV86hyp/6TXSJIjm5ec
2wX2UONdPN+DOJ84jYC4JbgJQrPnTj7ioD8uLX/WlyPcQzyF5keqFgj5eR5s13FskVWCuAWf5m9w
mhFEKFjVXDAr7gVgAJh/hL8P6Psrnf+LGfiM8JhnDepsHEYykGlpD3fzru2BGgqHWqPqFMcnyVGl
vysaIXiJz/eYKvO8RGcgd3DJAM/wPm9A0m/DWcmSnczOgTjoqkHcBg2H5uJMLvufzmjImi6LYEqq
v04ESDEN31cSUzqUYcayvMFOnI/WNsWbFIa5+Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 37776)
`pragma protect data_block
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
`pragma protect end_protected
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
