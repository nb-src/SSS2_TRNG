// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Fri Nov 29 13:05:47 2024
// Host        : AbishPC running 64-bit Ubuntu 22.04.4 LTS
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
  (* C_HAS_MEM_OUTPUT_REGS_A = "1" *) 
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 37840)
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
