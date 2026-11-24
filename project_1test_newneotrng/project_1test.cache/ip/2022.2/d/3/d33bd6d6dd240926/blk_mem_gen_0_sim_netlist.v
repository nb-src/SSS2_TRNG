// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Fri Nov 29 12:57:19 2024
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
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [4:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [4:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;

  wire [4:0]addra;
  wire [4:0]addrb;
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
  wire [4:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [4:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "5" *) 
  (* C_ADDRB_WIDTH = "5" *) 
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
  (* C_READ_DEPTH_A = "32" *) 
  (* C_READ_DEPTH_B = "32" *) 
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
  (* C_WRITE_DEPTH_A = "32" *) 
  (* C_WRITE_DEPTH_B = "32" *) 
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
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[4:0]),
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
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[4:0]),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 28384)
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
