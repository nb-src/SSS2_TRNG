// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Fri Nov 29 12:10:00 2024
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
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [3:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [15:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [15:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [0:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [3:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [15:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [15:0]doutb;

  wire [3:0]addra;
  wire [3:0]addrb;
  wire clka;
  wire clkb;
  wire [15:0]dina;
  wire [15:0]dinb;
  wire [15:0]douta;
  wire [15:0]doutb;
  wire ena;
  wire enb;
  wire [0:0]wea;
  wire [0:0]web;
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
  wire [3:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [15:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "4" *) 
  (* C_ADDRB_WIDTH = "4" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     3.0361 mW" *) 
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
  (* C_READ_DEPTH_A = "16" *) 
  (* C_READ_DEPTH_B = "16" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "16" *) 
  (* C_READ_WIDTH_B = "16" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "16" *) 
  (* C_WRITE_DEPTH_B = "16" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "16" *) 
  (* C_WRITE_WIDTH_B = "16" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_5 U0
       (.addra(addra),
        .addrb(addrb),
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
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[3:0]),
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
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[3:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[15:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19904)
`pragma protect data_block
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
48kBAmQ1+INpUzg=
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
