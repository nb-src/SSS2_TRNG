// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
// Date        : Fri Nov 29 12:45:05 2024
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
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [4:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [0:0]web;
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
  (* C_BYTE_SIZE = "9" *) 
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     5.9043 mW" *) 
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
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 28416)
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
