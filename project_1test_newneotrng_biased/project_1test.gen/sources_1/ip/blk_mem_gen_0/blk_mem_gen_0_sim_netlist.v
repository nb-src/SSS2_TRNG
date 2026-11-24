// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Fri Nov 29 13:05:47 2024
// Host        : AbishPC running 64-bit Ubuntu 22.04.4 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/abish/project_2/project_1test/project_1test.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 37808)
`pragma protect data_block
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
m+gqVOA9O7WWf8J4megfCaY=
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
