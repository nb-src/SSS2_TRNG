// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Sat Nov 28 12:31:29 2026
// Host        : Victor running 64-bit unknown
// Command     : write_verilog -force -mode funcsim
//               /home/nick/uni/SSS/SSS2_TRNG/project_1test_newneotrng/project_1test.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module blk_mem_gen_0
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
  blk_mem_gen_0_blk_mem_gen_v8_4_5 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 37744)
`pragma protect data_block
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
r8ISYQYjzJbuZQ==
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
