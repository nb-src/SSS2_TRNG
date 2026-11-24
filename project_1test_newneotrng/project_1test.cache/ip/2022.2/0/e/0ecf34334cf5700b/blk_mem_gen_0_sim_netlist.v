// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Fri Nov 29 13:02:17 2024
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
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    enb,
    web,
    addrb,
    dinb,
    doutb);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [9:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [9:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;

  wire [9:0]addra;
  wire [9:0]addrb;
  wire clka;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire enb;
  wire [3:0]wea;
  wire [3:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [9:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [9:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "10" *) 
  (* C_ADDRB_WIDTH = "10" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "1" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "1" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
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
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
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
       (.addra(addra),
        .addrb(addrb),
        .clka(clka),
        .clkb(1'b0),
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
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[9:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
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
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[9:0]),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 28736)
`pragma protect data_block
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
mK8SznHQHSo=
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
