-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
-- Date        : Sat Dec  5 14:25:44 2026
-- Host        : Victor running 64-bit unknown
-- Command     : write_vhdl -force -mode funcsim
--               /home/nick/uni/SSS/SSS2_TRNG/project_1test_newneotrng_biased/project_1test.gen/sources_1/bd/design_1/ip/design_1_top_0_0/design_1_top_0_0_sim_netlist.vhdl
-- Design      : design_1_top_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_top_0_0_dma_to_bram_bridge is
  port (
    enb : out STD_LOGIC;
    full_reg_0 : out STD_LOGIC;
    enable_trng_0 : out STD_LOGIC;
    \dinb_reg[31]_0\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \addrb_reg[11]_0\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    \web_reg[3]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    clk : in STD_LOGIC;
    rstb : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    enable_trng : in STD_LOGIC;
    \dinb_reg[31]_1\ : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_top_0_0_dma_to_bram_bridge : entity is "dma_to_bram_bridge";
end design_1_top_0_0_dma_to_bram_bridge;

architecture STRUCTURE of design_1_top_0_0_dma_to_bram_bridge is
  signal \FSM_onehot_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \addrb[11]_i_1_n_0\ : STD_LOGIC;
  signal address_counter : STD_LOGIC;
  signal \address_counter[7]_i_2_n_0\ : STD_LOGIC;
  signal \address_counter[9]_i_3_n_0\ : STD_LOGIC;
  signal address_counter_reg : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal byte_counter : STD_LOGIC;
  signal \byte_counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \byte_counter[1]_i_1_n_0\ : STD_LOGIC;
  signal \byte_counter_reg_n_0_[0]\ : STD_LOGIC;
  signal \byte_counter_reg_n_0_[1]\ : STD_LOGIC;
  signal \dinb[15]_i_1_n_0\ : STD_LOGIC;
  signal \dinb[23]_i_1_n_0\ : STD_LOGIC;
  signal \dinb[31]_i_1_n_0\ : STD_LOGIC;
  signal \dinb[7]_i_1_n_0\ : STD_LOGIC;
  signal enb_i_1_n_0 : STD_LOGIC;
  signal enb_i_2_n_0 : STD_LOGIC;
  signal full_i_1_n_0 : STD_LOGIC;
  signal full_i_2_n_0 : STD_LOGIC;
  signal \^full_reg_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \web[0]_i_1_n_0\ : STD_LOGIC;
  signal \web[1]_i_1_n_0\ : STD_LOGIC;
  signal \web[2]_i_1_n_0\ : STD_LOGIC;
  signal \web[3]_i_1_n_0\ : STD_LOGIC;
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "NEXT_BYTE:100,IDLE:001,WRITE:010";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "NEXT_BYTE:100,IDLE:001,WRITE:010";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "NEXT_BYTE:100,IDLE:001,WRITE:010";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \address_counter[0]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \address_counter[1]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \address_counter[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \address_counter[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \address_counter[4]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \address_counter[7]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \address_counter[9]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \byte_counter[0]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \byte_counter[1]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of enb_i_2 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of full_i_2 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of sample_en_i_1 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \web[0]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \web[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \web[2]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \web[3]_i_1\ : label is "soft_lutpair2";
begin
  full_reg_0 <= \^full_reg_0\;
\FSM_onehot_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DDDD00D0"
    )
        port map (
      I0 => Q(0),
      I1 => \^full_reg_0\,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => \FSM_onehot_state_reg_n_0_[1]\,
      I4 => byte_counter,
      O => \FSM_onehot_state[0]_i_1_n_0\
    );
\FSM_onehot_state[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F2F2F020"
    )
        port map (
      I0 => Q(0),
      I1 => \^full_reg_0\,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => \FSM_onehot_state_reg_n_0_[1]\,
      I4 => byte_counter,
      O => \FSM_onehot_state[1]_i_1_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => \FSM_onehot_state[0]_i_1_n_0\,
      PRE => rstb,
      Q => \FSM_onehot_state_reg_n_0_[0]\
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => \FSM_onehot_state[1]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[1]\
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => \FSM_onehot_state_reg_n_0_[1]\,
      Q => byte_counter
    );
\addrb[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => \^full_reg_0\,
      I2 => Q(0),
      O => \addrb[11]_i_1_n_0\
    );
\addrb_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[11]_i_1_n_0\,
      CLR => rstb,
      D => address_counter_reg(8),
      Q => \addrb_reg[11]_0\(8)
    );
\addrb_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[11]_i_1_n_0\,
      CLR => rstb,
      D => address_counter_reg(9),
      Q => \addrb_reg[11]_0\(9)
    );
\addrb_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[11]_i_1_n_0\,
      CLR => rstb,
      D => address_counter_reg(0),
      Q => \addrb_reg[11]_0\(0)
    );
\addrb_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[11]_i_1_n_0\,
      CLR => rstb,
      D => address_counter_reg(1),
      Q => \addrb_reg[11]_0\(1)
    );
\addrb_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[11]_i_1_n_0\,
      CLR => rstb,
      D => address_counter_reg(2),
      Q => \addrb_reg[11]_0\(2)
    );
\addrb_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[11]_i_1_n_0\,
      CLR => rstb,
      D => address_counter_reg(3),
      Q => \addrb_reg[11]_0\(3)
    );
\addrb_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[11]_i_1_n_0\,
      CLR => rstb,
      D => address_counter_reg(4),
      Q => \addrb_reg[11]_0\(4)
    );
\addrb_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[11]_i_1_n_0\,
      CLR => rstb,
      D => address_counter_reg(5),
      Q => \addrb_reg[11]_0\(5)
    );
\addrb_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[11]_i_1_n_0\,
      CLR => rstb,
      D => address_counter_reg(6),
      Q => \addrb_reg[11]_0\(6)
    );
\addrb_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[11]_i_1_n_0\,
      CLR => rstb,
      D => address_counter_reg(7),
      Q => \addrb_reg[11]_0\(7)
    );
\address_counter[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => address_counter_reg(0),
      O => p_0_in(0)
    );
\address_counter[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => address_counter_reg(0),
      I1 => address_counter_reg(1),
      O => p_0_in(1)
    );
\address_counter[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => address_counter_reg(0),
      I1 => address_counter_reg(1),
      I2 => address_counter_reg(2),
      O => p_0_in(2)
    );
\address_counter[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => address_counter_reg(3),
      I1 => address_counter_reg(0),
      I2 => address_counter_reg(1),
      I3 => address_counter_reg(2),
      O => p_0_in(3)
    );
\address_counter[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => address_counter_reg(4),
      I1 => address_counter_reg(2),
      I2 => address_counter_reg(1),
      I3 => address_counter_reg(0),
      I4 => address_counter_reg(3),
      O => p_0_in(4)
    );
\address_counter[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(5),
      I1 => address_counter_reg(3),
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(2),
      I4 => address_counter_reg(1),
      I5 => address_counter_reg(0),
      O => p_0_in(5)
    );
\address_counter[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => address_counter_reg(6),
      I1 => \address_counter[7]_i_2_n_0\,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(3),
      I4 => address_counter_reg(5),
      O => p_0_in(6)
    );
\address_counter[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(7),
      I1 => address_counter_reg(5),
      I2 => address_counter_reg(3),
      I3 => address_counter_reg(4),
      I4 => \address_counter[7]_i_2_n_0\,
      I5 => address_counter_reg(6),
      O => p_0_in(7)
    );
\address_counter[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => address_counter_reg(2),
      I1 => address_counter_reg(1),
      I2 => address_counter_reg(0),
      O => \address_counter[7]_i_2_n_0\
    );
\address_counter[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => address_counter_reg(8),
      I1 => address_counter_reg(7),
      I2 => address_counter_reg(6),
      I3 => \address_counter[9]_i_3_n_0\,
      O => p_0_in(8)
    );
\address_counter[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => byte_counter,
      I1 => \byte_counter_reg_n_0_[1]\,
      I2 => \byte_counter_reg_n_0_[0]\,
      O => address_counter
    );
\address_counter[9]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => address_counter_reg(9),
      I1 => address_counter_reg(8),
      I2 => address_counter_reg(6),
      I3 => address_counter_reg(7),
      I4 => \address_counter[9]_i_3_n_0\,
      O => p_0_in(9)
    );
\address_counter[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => address_counter_reg(5),
      I1 => address_counter_reg(3),
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(2),
      I4 => address_counter_reg(1),
      I5 => address_counter_reg(0),
      O => \address_counter[9]_i_3_n_0\
    );
\address_counter_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => rstb,
      D => p_0_in(0),
      Q => address_counter_reg(0)
    );
\address_counter_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => rstb,
      D => p_0_in(1),
      Q => address_counter_reg(1)
    );
\address_counter_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => rstb,
      D => p_0_in(2),
      Q => address_counter_reg(2)
    );
\address_counter_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => rstb,
      D => p_0_in(3),
      Q => address_counter_reg(3)
    );
\address_counter_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => rstb,
      D => p_0_in(4),
      Q => address_counter_reg(4)
    );
\address_counter_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => rstb,
      D => p_0_in(5),
      Q => address_counter_reg(5)
    );
\address_counter_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => rstb,
      D => p_0_in(6),
      Q => address_counter_reg(6)
    );
\address_counter_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => rstb,
      D => p_0_in(7),
      Q => address_counter_reg(7)
    );
\address_counter_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => rstb,
      D => p_0_in(8),
      Q => address_counter_reg(8)
    );
\address_counter_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => rstb,
      D => p_0_in(9),
      Q => address_counter_reg(9)
    );
\byte_counter[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => byte_counter,
      I1 => \byte_counter_reg_n_0_[0]\,
      O => \byte_counter[0]_i_1_n_0\
    );
\byte_counter[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[0]\,
      I1 => byte_counter,
      I2 => \byte_counter_reg_n_0_[1]\,
      O => \byte_counter[1]_i_1_n_0\
    );
\byte_counter_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => \byte_counter[0]_i_1_n_0\,
      Q => \byte_counter_reg_n_0_[0]\
    );
\byte_counter_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => \byte_counter[1]_i_1_n_0\,
      Q => \byte_counter_reg_n_0_[1]\
    );
\dinb[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000E00000"
    )
        port map (
      I0 => byte_counter,
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => Q(0),
      I3 => \^full_reg_0\,
      I4 => \byte_counter_reg_n_0_[0]\,
      I5 => \byte_counter_reg_n_0_[1]\,
      O => \dinb[15]_i_1_n_0\
    );
\dinb[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000E00000"
    )
        port map (
      I0 => byte_counter,
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => Q(0),
      I3 => \^full_reg_0\,
      I4 => \byte_counter_reg_n_0_[1]\,
      I5 => \byte_counter_reg_n_0_[0]\,
      O => \dinb[23]_i_1_n_0\
    );
\dinb[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00E0000000000000"
    )
        port map (
      I0 => byte_counter,
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => Q(0),
      I3 => \^full_reg_0\,
      I4 => \byte_counter_reg_n_0_[0]\,
      I5 => \byte_counter_reg_n_0_[1]\,
      O => \dinb[31]_i_1_n_0\
    );
\dinb[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0004000400040000"
    )
        port map (
      I0 => \^full_reg_0\,
      I1 => Q(0),
      I2 => \byte_counter_reg_n_0_[1]\,
      I3 => \byte_counter_reg_n_0_[0]\,
      I4 => byte_counter,
      I5 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \dinb[7]_i_1_n_0\
    );
\dinb_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(0),
      Q => \dinb_reg[31]_0\(0)
    );
\dinb_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(2),
      Q => \dinb_reg[31]_0\(10)
    );
\dinb_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(3),
      Q => \dinb_reg[31]_0\(11)
    );
\dinb_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(4),
      Q => \dinb_reg[31]_0\(12)
    );
\dinb_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(5),
      Q => \dinb_reg[31]_0\(13)
    );
\dinb_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(6),
      Q => \dinb_reg[31]_0\(14)
    );
\dinb_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(7),
      Q => \dinb_reg[31]_0\(15)
    );
\dinb_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(0),
      Q => \dinb_reg[31]_0\(16)
    );
\dinb_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(1),
      Q => \dinb_reg[31]_0\(17)
    );
\dinb_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(2),
      Q => \dinb_reg[31]_0\(18)
    );
\dinb_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(3),
      Q => \dinb_reg[31]_0\(19)
    );
\dinb_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(1),
      Q => \dinb_reg[31]_0\(1)
    );
\dinb_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(4),
      Q => \dinb_reg[31]_0\(20)
    );
\dinb_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(5),
      Q => \dinb_reg[31]_0\(21)
    );
\dinb_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(6),
      Q => \dinb_reg[31]_0\(22)
    );
\dinb_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(7),
      Q => \dinb_reg[31]_0\(23)
    );
\dinb_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(0),
      Q => \dinb_reg[31]_0\(24)
    );
\dinb_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(1),
      Q => \dinb_reg[31]_0\(25)
    );
\dinb_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(2),
      Q => \dinb_reg[31]_0\(26)
    );
\dinb_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(3),
      Q => \dinb_reg[31]_0\(27)
    );
\dinb_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(4),
      Q => \dinb_reg[31]_0\(28)
    );
\dinb_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(5),
      Q => \dinb_reg[31]_0\(29)
    );
\dinb_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(2),
      Q => \dinb_reg[31]_0\(2)
    );
\dinb_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(6),
      Q => \dinb_reg[31]_0\(30)
    );
\dinb_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(7),
      Q => \dinb_reg[31]_0\(31)
    );
\dinb_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(3),
      Q => \dinb_reg[31]_0\(3)
    );
\dinb_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(4),
      Q => \dinb_reg[31]_0\(4)
    );
\dinb_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(5),
      Q => \dinb_reg[31]_0\(5)
    );
\dinb_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(6),
      Q => \dinb_reg[31]_0\(6)
    );
\dinb_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(7),
      Q => \dinb_reg[31]_0\(7)
    );
\dinb_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(0),
      Q => \dinb_reg[31]_0\(8)
    );
\dinb_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => rstb,
      D => \dinb_reg[31]_1\(1),
      Q => \dinb_reg[31]_0\(9)
    );
enb_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFEAA"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => byte_counter,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => Q(0),
      I4 => \^full_reg_0\,
      O => enb_i_1_n_0
    );
enb_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4440"
    )
        port map (
      I0 => \^full_reg_0\,
      I1 => Q(0),
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => byte_counter,
      O => enb_i_2_n_0
    );
enb_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => enb_i_1_n_0,
      CLR => rstb,
      D => enb_i_2_n_0,
      Q => enb
    );
full_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF80000000"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[0]\,
      I1 => \byte_counter_reg_n_0_[1]\,
      I2 => byte_counter,
      I3 => address_counter_reg(9),
      I4 => full_i_2_n_0,
      I5 => \^full_reg_0\,
      O => full_i_1_n_0
    );
full_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \address_counter[9]_i_3_n_0\,
      I1 => address_counter_reg(7),
      I2 => address_counter_reg(6),
      I3 => address_counter_reg(8),
      O => full_i_2_n_0
    );
full_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => full_i_1_n_0,
      Q => \^full_reg_0\
    );
sample_en_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => enable_trng,
      I1 => \^full_reg_0\,
      O => enable_trng_0
    );
\web[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1110"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[1]\,
      I1 => \byte_counter_reg_n_0_[0]\,
      I2 => byte_counter,
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \web[0]_i_1_n_0\
    );
\web[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E0"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => byte_counter,
      I2 => \byte_counter_reg_n_0_[0]\,
      I3 => \byte_counter_reg_n_0_[1]\,
      O => \web[1]_i_1_n_0\
    );
\web[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E0"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => byte_counter,
      I2 => \byte_counter_reg_n_0_[1]\,
      I3 => \byte_counter_reg_n_0_[0]\,
      O => \web[2]_i_1_n_0\
    );
\web[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[0]\,
      I1 => \byte_counter_reg_n_0_[1]\,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => byte_counter,
      O => \web[3]_i_1_n_0\
    );
\web_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => enb_i_1_n_0,
      CLR => rstb,
      D => \web[0]_i_1_n_0\,
      Q => \web_reg[3]_0\(0)
    );
\web_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => enb_i_1_n_0,
      CLR => rstb,
      D => \web[1]_i_1_n_0\,
      Q => \web_reg[3]_0\(1)
    );
\web_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => enb_i_1_n_0,
      CLR => rstb,
      D => \web[2]_i_1_n_0\,
      Q => \web_reg[3]_0\(2)
    );
\web_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => enb_i_1_n_0,
      CLR => rstb,
      D => \web[3]_i_1_n_0\,
      Q => \web_reg[3]_0\(3)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_top_0_0_neoTRNG_cell is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[32]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    sample_en : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_0\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_top_0_0_neoTRNG_cell : entity is "neoTRNG_cell";
end design_1_top_0_0_neoTRNG_cell;

architecture STRUCTURE of design_1_top_0_0_neoTRNG_cell is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 32 downto 0 );
  signal \ring_osc_gen[0].latch_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal sreg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_en,
      O => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\
    );
\ring_osc_gen[0].latch_reg[0]_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[32]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_32,
      G => \^q\(0),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \ring_osc_gen[0].latch_reg[0]_i_2_n_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sample_en,
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(31),
      Q => \^q\(0)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => latch(32),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_0\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized1\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    D : out STD_LOGIC_VECTOR ( 2 downto 0 );
    \sreg_reg[34]_0\ : out STD_LOGIC;
    \sync_reg[0]_0\ : in STD_LOGIC;
    \sample_sreg_reg[2]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    sample_en : in STD_LOGIC;
    \sample_sreg_reg[2]_0\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \sample_sreg_reg[2]_1\ : in STD_LOGIC;
    \sample_sreg_reg[2]_2\ : in STD_LOGIC;
    \sample_sreg_reg[2]_3\ : in STD_LOGIC;
    \sample_sreg_reg[2]_4\ : in STD_LOGIC;
    \sample_sreg[2]_i_2_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_3\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    \sreg_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized1\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized1\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized1\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 34 downto 0 );
  signal rnd_o17_in : STD_LOGIC;
  signal \sample_sreg[2]_i_2_n_0\ : STD_LOGIC;
  signal \sample_sreg[2]_i_3_n_0\ : STD_LOGIC;
  signal sreg : STD_LOGIC_VECTOR ( 33 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \sample_sreg[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \sample_sreg[1]_i_1\ : label is "soft_lutpair8";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[34]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => \^q\(0),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sample_sreg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \sample_sreg_reg[2]\(0),
      I1 => sample_en,
      I2 => \sample_sreg[2]_i_2_n_0\,
      O => D(0)
    );
\sample_sreg[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4004"
    )
        port map (
      I0 => \sample_sreg_reg[2]\(0),
      I1 => sample_en,
      I2 => \sample_sreg[2]_i_2_n_0\,
      I3 => \sample_sreg_reg[2]_0\(0),
      O => D(1)
    );
\sample_sreg[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4004"
    )
        port map (
      I0 => \sample_sreg_reg[2]\(0),
      I1 => sample_en,
      I2 => \sample_sreg[2]_i_2_n_0\,
      I3 => \sample_sreg_reg[2]_0\(1),
      O => D(2)
    );
\sample_sreg[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"96696996"
    )
        port map (
      I0 => \sample_sreg[2]_i_3_n_0\,
      I1 => \sample_sreg_reg[2]_1\,
      I2 => \sample_sreg_reg[2]_2\,
      I3 => \sample_sreg_reg[2]_3\,
      I4 => \sample_sreg_reg[2]_4\,
      O => \sample_sreg[2]_i_2_n_0\
    );
\sample_sreg[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"69969669"
    )
        port map (
      I0 => rnd_o17_in,
      I1 => \sample_sreg[2]_i_2_0\(0),
      I2 => \sample_sreg[2]_i_2_1\(0),
      I3 => \sample_sreg[2]_i_2_2\(0),
      I4 => \sample_sreg[2]_i_2_3\(0),
      O => \sample_sreg[2]_i_3_n_0\
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sreg_reg[0]_0\(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => \^q\(0)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(34),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => rnd_o17_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized11\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[44]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized11\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized11\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized11\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 44 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 43 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[44]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => \^q\(0),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => \^q\(0)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(44),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized13\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[46]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized13\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized13\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized13\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 46 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 45 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[46]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => \^q\(0),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => \^q\(0)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(46),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized15\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[1]_0\ : out STD_LOGIC;
    \sreg_reg[48]_0\ : out STD_LOGIC;
    \sync_reg[0]_0\ : in STD_LOGIC;
    \sample_sreg[2]_i_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized15\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized15\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized15\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 48 downto 0 );
  signal rnd_o10_in : STD_LOGIC;
  signal sreg : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[48]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => \^q\(0),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sample_sreg[2]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => rnd_o10_in,
      I1 => \sample_sreg[2]_i_2\(0),
      I2 => \sample_sreg[2]_i_2_0\(0),
      I3 => \sample_sreg[2]_i_2_1\(0),
      O => \sync_reg[1]_0\
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => \^q\(0)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(48),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => rnd_o10_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized17\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[50]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized17\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized17\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized17\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 50 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 49 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[50]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => \^q\(0),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(49),
      Q => \^q\(0)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(50),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized19\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[52]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    \sreg_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized19\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized19\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized19\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_51 : STD_LOGIC;
  signal inv_out_52 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 52 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 51 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[51].latch_reg[51]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[51].latch_reg[51]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[52].latch_reg[52]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[52].latch_reg[52]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(52),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[52]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => sreg(50),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[51].latch_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_51,
      G => sreg(51),
      GE => '1',
      Q => latch(51)
    );
\ring_osc_gen[51].latch_reg[51]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_51
    );
\ring_osc_gen[52].latch_reg[52]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_52,
      G => \^q\(0),
      GE => '1',
      Q => latch(52)
    );
\ring_osc_gen[52].latch_reg[52]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(51),
      O => inv_out_52
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sreg_reg[0]_0\(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(49),
      Q => sreg(50)
    );
\sreg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(50),
      Q => sreg(51)
    );
\sreg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(51),
      Q => \^q\(0)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(52),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized21\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[54]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized21\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized21\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized21\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_51 : STD_LOGIC;
  signal inv_out_52 : STD_LOGIC;
  signal inv_out_53 : STD_LOGIC;
  signal inv_out_54 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 54 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 53 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[51].latch_reg[51]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[51].latch_reg[51]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[52].latch_reg[52]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[52].latch_reg[52]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[53].latch_reg[53]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[53].latch_reg[53]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[54].latch_reg[54]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[54].latch_reg[54]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(54),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[54]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => sreg(50),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[51].latch_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_51,
      G => sreg(51),
      GE => '1',
      Q => latch(51)
    );
\ring_osc_gen[51].latch_reg[51]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_51
    );
\ring_osc_gen[52].latch_reg[52]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_52,
      G => sreg(52),
      GE => '1',
      Q => latch(52)
    );
\ring_osc_gen[52].latch_reg[52]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(51),
      O => inv_out_52
    );
\ring_osc_gen[53].latch_reg[53]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_53,
      G => sreg(53),
      GE => '1',
      Q => latch(53)
    );
\ring_osc_gen[53].latch_reg[53]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(52),
      O => inv_out_53
    );
\ring_osc_gen[54].latch_reg[54]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_54,
      G => \^q\(0),
      GE => '1',
      Q => latch(54)
    );
\ring_osc_gen[54].latch_reg[54]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(53),
      O => inv_out_54
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(49),
      Q => sreg(50)
    );
\sreg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(50),
      Q => sreg(51)
    );
\sreg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(51),
      Q => sreg(52)
    );
\sreg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(52),
      Q => sreg(53)
    );
\sreg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(53),
      Q => \^q\(0)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(54),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized23\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[1]_0\ : out STD_LOGIC;
    \sreg_reg[56]_0\ : out STD_LOGIC;
    \sync_reg[0]_0\ : in STD_LOGIC;
    \sample_sreg[2]_i_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized23\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized23\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized23\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_51 : STD_LOGIC;
  signal inv_out_52 : STD_LOGIC;
  signal inv_out_53 : STD_LOGIC;
  signal inv_out_54 : STD_LOGIC;
  signal inv_out_55 : STD_LOGIC;
  signal inv_out_56 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 56 downto 0 );
  signal rnd_o6_in : STD_LOGIC;
  signal sreg : STD_LOGIC_VECTOR ( 55 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[51].latch_reg[51]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[51].latch_reg[51]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[52].latch_reg[52]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[52].latch_reg[52]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[53].latch_reg[53]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[53].latch_reg[53]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[54].latch_reg[54]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[54].latch_reg[54]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[55].latch_reg[55]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[55].latch_reg[55]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[56].latch_reg[56]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[56].latch_reg[56]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(56),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[56]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => sreg(50),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[51].latch_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_51,
      G => sreg(51),
      GE => '1',
      Q => latch(51)
    );
\ring_osc_gen[51].latch_reg[51]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_51
    );
\ring_osc_gen[52].latch_reg[52]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_52,
      G => sreg(52),
      GE => '1',
      Q => latch(52)
    );
\ring_osc_gen[52].latch_reg[52]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(51),
      O => inv_out_52
    );
\ring_osc_gen[53].latch_reg[53]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_53,
      G => sreg(53),
      GE => '1',
      Q => latch(53)
    );
\ring_osc_gen[53].latch_reg[53]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(52),
      O => inv_out_53
    );
\ring_osc_gen[54].latch_reg[54]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_54,
      G => sreg(54),
      GE => '1',
      Q => latch(54)
    );
\ring_osc_gen[54].latch_reg[54]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(53),
      O => inv_out_54
    );
\ring_osc_gen[55].latch_reg[55]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_55,
      G => sreg(55),
      GE => '1',
      Q => latch(55)
    );
\ring_osc_gen[55].latch_reg[55]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(54),
      O => inv_out_55
    );
\ring_osc_gen[56].latch_reg[56]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_56,
      G => \^q\(0),
      GE => '1',
      Q => latch(56)
    );
\ring_osc_gen[56].latch_reg[56]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(55),
      O => inv_out_56
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sample_sreg[2]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => rnd_o6_in,
      I1 => \sample_sreg[2]_i_2\(0),
      I2 => \sample_sreg[2]_i_2_0\(0),
      I3 => \sample_sreg[2]_i_2_1\(0),
      O => \sync_reg[1]_0\
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(49),
      Q => sreg(50)
    );
\sreg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(50),
      Q => sreg(51)
    );
\sreg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(51),
      Q => sreg(52)
    );
\sreg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(52),
      Q => sreg(53)
    );
\sreg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(53),
      Q => sreg(54)
    );
\sreg_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(54),
      Q => sreg(55)
    );
\sreg_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(55),
      Q => \^q\(0)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(56),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => rnd_o6_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized25\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[58]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized25\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized25\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized25\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_51 : STD_LOGIC;
  signal inv_out_52 : STD_LOGIC;
  signal inv_out_53 : STD_LOGIC;
  signal inv_out_54 : STD_LOGIC;
  signal inv_out_55 : STD_LOGIC;
  signal inv_out_56 : STD_LOGIC;
  signal inv_out_57 : STD_LOGIC;
  signal inv_out_58 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 58 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 57 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[51].latch_reg[51]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[51].latch_reg[51]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[52].latch_reg[52]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[52].latch_reg[52]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[53].latch_reg[53]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[53].latch_reg[53]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[54].latch_reg[54]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[54].latch_reg[54]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[55].latch_reg[55]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[55].latch_reg[55]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[56].latch_reg[56]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[56].latch_reg[56]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[57].latch_reg[57]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[57].latch_reg[57]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[58].latch_reg[58]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[58].latch_reg[58]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(58),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[58]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => sreg(50),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[51].latch_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_51,
      G => sreg(51),
      GE => '1',
      Q => latch(51)
    );
\ring_osc_gen[51].latch_reg[51]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_51
    );
\ring_osc_gen[52].latch_reg[52]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_52,
      G => sreg(52),
      GE => '1',
      Q => latch(52)
    );
\ring_osc_gen[52].latch_reg[52]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(51),
      O => inv_out_52
    );
\ring_osc_gen[53].latch_reg[53]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_53,
      G => sreg(53),
      GE => '1',
      Q => latch(53)
    );
\ring_osc_gen[53].latch_reg[53]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(52),
      O => inv_out_53
    );
\ring_osc_gen[54].latch_reg[54]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_54,
      G => sreg(54),
      GE => '1',
      Q => latch(54)
    );
\ring_osc_gen[54].latch_reg[54]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(53),
      O => inv_out_54
    );
\ring_osc_gen[55].latch_reg[55]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_55,
      G => sreg(55),
      GE => '1',
      Q => latch(55)
    );
\ring_osc_gen[55].latch_reg[55]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(54),
      O => inv_out_55
    );
\ring_osc_gen[56].latch_reg[56]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_56,
      G => sreg(56),
      GE => '1',
      Q => latch(56)
    );
\ring_osc_gen[56].latch_reg[56]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(55),
      O => inv_out_56
    );
\ring_osc_gen[57].latch_reg[57]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_57,
      G => sreg(57),
      GE => '1',
      Q => latch(57)
    );
\ring_osc_gen[57].latch_reg[57]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(56),
      O => inv_out_57
    );
\ring_osc_gen[58].latch_reg[58]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_58,
      G => \^q\(0),
      GE => '1',
      Q => latch(58)
    );
\ring_osc_gen[58].latch_reg[58]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(57),
      O => inv_out_58
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(49),
      Q => sreg(50)
    );
\sreg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(50),
      Q => sreg(51)
    );
\sreg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(51),
      Q => sreg(52)
    );
\sreg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(52),
      Q => sreg(53)
    );
\sreg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(53),
      Q => sreg(54)
    );
\sreg_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(54),
      Q => sreg(55)
    );
\sreg_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(55),
      Q => sreg(56)
    );
\sreg_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(56),
      Q => sreg(57)
    );
\sreg_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(57),
      Q => \^q\(0)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(58),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized27\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[1]_0\ : out STD_LOGIC;
    \sreg_reg[60]_0\ : out STD_LOGIC;
    \sync_reg[0]_0\ : in STD_LOGIC;
    \sample_sreg[2]_i_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized27\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized27\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized27\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_51 : STD_LOGIC;
  signal inv_out_52 : STD_LOGIC;
  signal inv_out_53 : STD_LOGIC;
  signal inv_out_54 : STD_LOGIC;
  signal inv_out_55 : STD_LOGIC;
  signal inv_out_56 : STD_LOGIC;
  signal inv_out_57 : STD_LOGIC;
  signal inv_out_58 : STD_LOGIC;
  signal inv_out_59 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_60 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 60 downto 0 );
  signal rnd_o4_in : STD_LOGIC;
  signal sreg : STD_LOGIC_VECTOR ( 59 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[51].latch_reg[51]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[51].latch_reg[51]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[52].latch_reg[52]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[52].latch_reg[52]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[53].latch_reg[53]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[53].latch_reg[53]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[54].latch_reg[54]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[54].latch_reg[54]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[55].latch_reg[55]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[55].latch_reg[55]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[56].latch_reg[56]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[56].latch_reg[56]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[57].latch_reg[57]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[57].latch_reg[57]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[58].latch_reg[58]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[58].latch_reg[58]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[59].latch_reg[59]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[59].latch_reg[59]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[60].latch_reg[60]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[60].latch_reg[60]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(60),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[60]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => sreg(50),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[51].latch_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_51,
      G => sreg(51),
      GE => '1',
      Q => latch(51)
    );
\ring_osc_gen[51].latch_reg[51]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_51
    );
\ring_osc_gen[52].latch_reg[52]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_52,
      G => sreg(52),
      GE => '1',
      Q => latch(52)
    );
\ring_osc_gen[52].latch_reg[52]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(51),
      O => inv_out_52
    );
\ring_osc_gen[53].latch_reg[53]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_53,
      G => sreg(53),
      GE => '1',
      Q => latch(53)
    );
\ring_osc_gen[53].latch_reg[53]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(52),
      O => inv_out_53
    );
\ring_osc_gen[54].latch_reg[54]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_54,
      G => sreg(54),
      GE => '1',
      Q => latch(54)
    );
\ring_osc_gen[54].latch_reg[54]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(53),
      O => inv_out_54
    );
\ring_osc_gen[55].latch_reg[55]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_55,
      G => sreg(55),
      GE => '1',
      Q => latch(55)
    );
\ring_osc_gen[55].latch_reg[55]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(54),
      O => inv_out_55
    );
\ring_osc_gen[56].latch_reg[56]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_56,
      G => sreg(56),
      GE => '1',
      Q => latch(56)
    );
\ring_osc_gen[56].latch_reg[56]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(55),
      O => inv_out_56
    );
\ring_osc_gen[57].latch_reg[57]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_57,
      G => sreg(57),
      GE => '1',
      Q => latch(57)
    );
\ring_osc_gen[57].latch_reg[57]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(56),
      O => inv_out_57
    );
\ring_osc_gen[58].latch_reg[58]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_58,
      G => sreg(58),
      GE => '1',
      Q => latch(58)
    );
\ring_osc_gen[58].latch_reg[58]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(57),
      O => inv_out_58
    );
\ring_osc_gen[59].latch_reg[59]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_59,
      G => sreg(59),
      GE => '1',
      Q => latch(59)
    );
\ring_osc_gen[59].latch_reg[59]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(58),
      O => inv_out_59
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[60].latch_reg[60]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_60,
      G => \^q\(0),
      GE => '1',
      Q => latch(60)
    );
\ring_osc_gen[60].latch_reg[60]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(59),
      O => inv_out_60
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sample_sreg[2]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => rnd_o4_in,
      I1 => \sample_sreg[2]_i_2\(0),
      I2 => \sample_sreg[2]_i_2_0\(0),
      I3 => \sample_sreg[2]_i_2_1\(0),
      O => \sync_reg[1]_0\
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(49),
      Q => sreg(50)
    );
\sreg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(50),
      Q => sreg(51)
    );
\sreg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(51),
      Q => sreg(52)
    );
\sreg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(52),
      Q => sreg(53)
    );
\sreg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(53),
      Q => sreg(54)
    );
\sreg_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(54),
      Q => sreg(55)
    );
\sreg_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(55),
      Q => sreg(56)
    );
\sreg_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(56),
      Q => sreg(57)
    );
\sreg_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(57),
      Q => sreg(58)
    );
\sreg_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(58),
      Q => sreg(59)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(59),
      Q => \^q\(0)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(60),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => rnd_o4_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized29\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[62]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized29\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized29\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized29\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_51 : STD_LOGIC;
  signal inv_out_52 : STD_LOGIC;
  signal inv_out_53 : STD_LOGIC;
  signal inv_out_54 : STD_LOGIC;
  signal inv_out_55 : STD_LOGIC;
  signal inv_out_56 : STD_LOGIC;
  signal inv_out_57 : STD_LOGIC;
  signal inv_out_58 : STD_LOGIC;
  signal inv_out_59 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_60 : STD_LOGIC;
  signal inv_out_61 : STD_LOGIC;
  signal inv_out_62 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 62 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 61 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[51].latch_reg[51]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[51].latch_reg[51]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[52].latch_reg[52]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[52].latch_reg[52]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[53].latch_reg[53]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[53].latch_reg[53]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[54].latch_reg[54]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[54].latch_reg[54]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[55].latch_reg[55]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[55].latch_reg[55]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[56].latch_reg[56]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[56].latch_reg[56]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[57].latch_reg[57]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[57].latch_reg[57]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[58].latch_reg[58]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[58].latch_reg[58]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[59].latch_reg[59]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[59].latch_reg[59]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[60].latch_reg[60]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[60].latch_reg[60]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[61].latch_reg[61]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[61].latch_reg[61]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[62].latch_reg[62]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[62].latch_reg[62]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(62),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[62]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => sreg(50),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[51].latch_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_51,
      G => sreg(51),
      GE => '1',
      Q => latch(51)
    );
\ring_osc_gen[51].latch_reg[51]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_51
    );
\ring_osc_gen[52].latch_reg[52]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_52,
      G => sreg(52),
      GE => '1',
      Q => latch(52)
    );
\ring_osc_gen[52].latch_reg[52]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(51),
      O => inv_out_52
    );
\ring_osc_gen[53].latch_reg[53]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_53,
      G => sreg(53),
      GE => '1',
      Q => latch(53)
    );
\ring_osc_gen[53].latch_reg[53]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(52),
      O => inv_out_53
    );
\ring_osc_gen[54].latch_reg[54]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_54,
      G => sreg(54),
      GE => '1',
      Q => latch(54)
    );
\ring_osc_gen[54].latch_reg[54]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(53),
      O => inv_out_54
    );
\ring_osc_gen[55].latch_reg[55]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_55,
      G => sreg(55),
      GE => '1',
      Q => latch(55)
    );
\ring_osc_gen[55].latch_reg[55]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(54),
      O => inv_out_55
    );
\ring_osc_gen[56].latch_reg[56]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_56,
      G => sreg(56),
      GE => '1',
      Q => latch(56)
    );
\ring_osc_gen[56].latch_reg[56]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(55),
      O => inv_out_56
    );
\ring_osc_gen[57].latch_reg[57]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_57,
      G => sreg(57),
      GE => '1',
      Q => latch(57)
    );
\ring_osc_gen[57].latch_reg[57]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(56),
      O => inv_out_57
    );
\ring_osc_gen[58].latch_reg[58]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_58,
      G => sreg(58),
      GE => '1',
      Q => latch(58)
    );
\ring_osc_gen[58].latch_reg[58]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(57),
      O => inv_out_58
    );
\ring_osc_gen[59].latch_reg[59]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_59,
      G => sreg(59),
      GE => '1',
      Q => latch(59)
    );
\ring_osc_gen[59].latch_reg[59]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(58),
      O => inv_out_59
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[60].latch_reg[60]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_60,
      G => sreg(60),
      GE => '1',
      Q => latch(60)
    );
\ring_osc_gen[60].latch_reg[60]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(59),
      O => inv_out_60
    );
\ring_osc_gen[61].latch_reg[61]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_61,
      G => sreg(61),
      GE => '1',
      Q => latch(61)
    );
\ring_osc_gen[61].latch_reg[61]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(60),
      O => inv_out_61
    );
\ring_osc_gen[62].latch_reg[62]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_62,
      G => \^q\(0),
      GE => '1',
      Q => latch(62)
    );
\ring_osc_gen[62].latch_reg[62]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(61),
      O => inv_out_62
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(49),
      Q => sreg(50)
    );
\sreg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(50),
      Q => sreg(51)
    );
\sreg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(51),
      Q => sreg(52)
    );
\sreg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(52),
      Q => sreg(53)
    );
\sreg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(53),
      Q => sreg(54)
    );
\sreg_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(54),
      Q => sreg(55)
    );
\sreg_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(55),
      Q => sreg(56)
    );
\sreg_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(56),
      Q => sreg(57)
    );
\sreg_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(57),
      Q => sreg(58)
    );
\sreg_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(58),
      Q => sreg(59)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(59),
      Q => sreg(60)
    );
\sreg_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(60),
      Q => sreg(61)
    );
\sreg_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(61),
      Q => \^q\(0)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(62),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized3\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[36]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized3\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized3\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized3\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 36 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 35 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[36]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => \^q\(0),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => \^q\(0)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(36),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized31\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[64]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized31\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized31\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized31\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_51 : STD_LOGIC;
  signal inv_out_52 : STD_LOGIC;
  signal inv_out_53 : STD_LOGIC;
  signal inv_out_54 : STD_LOGIC;
  signal inv_out_55 : STD_LOGIC;
  signal inv_out_56 : STD_LOGIC;
  signal inv_out_57 : STD_LOGIC;
  signal inv_out_58 : STD_LOGIC;
  signal inv_out_59 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_60 : STD_LOGIC;
  signal inv_out_61 : STD_LOGIC;
  signal inv_out_62 : STD_LOGIC;
  signal inv_out_63 : STD_LOGIC;
  signal inv_out_64 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 64 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[51].latch_reg[51]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[51].latch_reg[51]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[52].latch_reg[52]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[52].latch_reg[52]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[53].latch_reg[53]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[53].latch_reg[53]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[54].latch_reg[54]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[54].latch_reg[54]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[55].latch_reg[55]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[55].latch_reg[55]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[56].latch_reg[56]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[56].latch_reg[56]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[57].latch_reg[57]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[57].latch_reg[57]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[58].latch_reg[58]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[58].latch_reg[58]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[59].latch_reg[59]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[59].latch_reg[59]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[60].latch_reg[60]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[60].latch_reg[60]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[61].latch_reg[61]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[61].latch_reg[61]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[62].latch_reg[62]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[62].latch_reg[62]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[63].latch_reg[63]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[63].latch_reg[63]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[64].latch_reg[64]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[64].latch_reg[64]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(64),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[64]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => sreg(50),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[51].latch_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_51,
      G => sreg(51),
      GE => '1',
      Q => latch(51)
    );
\ring_osc_gen[51].latch_reg[51]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_51
    );
\ring_osc_gen[52].latch_reg[52]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_52,
      G => sreg(52),
      GE => '1',
      Q => latch(52)
    );
\ring_osc_gen[52].latch_reg[52]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(51),
      O => inv_out_52
    );
\ring_osc_gen[53].latch_reg[53]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_53,
      G => sreg(53),
      GE => '1',
      Q => latch(53)
    );
\ring_osc_gen[53].latch_reg[53]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(52),
      O => inv_out_53
    );
\ring_osc_gen[54].latch_reg[54]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_54,
      G => sreg(54),
      GE => '1',
      Q => latch(54)
    );
\ring_osc_gen[54].latch_reg[54]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(53),
      O => inv_out_54
    );
\ring_osc_gen[55].latch_reg[55]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_55,
      G => sreg(55),
      GE => '1',
      Q => latch(55)
    );
\ring_osc_gen[55].latch_reg[55]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(54),
      O => inv_out_55
    );
\ring_osc_gen[56].latch_reg[56]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_56,
      G => sreg(56),
      GE => '1',
      Q => latch(56)
    );
\ring_osc_gen[56].latch_reg[56]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(55),
      O => inv_out_56
    );
\ring_osc_gen[57].latch_reg[57]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_57,
      G => sreg(57),
      GE => '1',
      Q => latch(57)
    );
\ring_osc_gen[57].latch_reg[57]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(56),
      O => inv_out_57
    );
\ring_osc_gen[58].latch_reg[58]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_58,
      G => sreg(58),
      GE => '1',
      Q => latch(58)
    );
\ring_osc_gen[58].latch_reg[58]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(57),
      O => inv_out_58
    );
\ring_osc_gen[59].latch_reg[59]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_59,
      G => sreg(59),
      GE => '1',
      Q => latch(59)
    );
\ring_osc_gen[59].latch_reg[59]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(58),
      O => inv_out_59
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[60].latch_reg[60]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_60,
      G => sreg(60),
      GE => '1',
      Q => latch(60)
    );
\ring_osc_gen[60].latch_reg[60]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(59),
      O => inv_out_60
    );
\ring_osc_gen[61].latch_reg[61]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_61,
      G => sreg(61),
      GE => '1',
      Q => latch(61)
    );
\ring_osc_gen[61].latch_reg[61]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(60),
      O => inv_out_61
    );
\ring_osc_gen[62].latch_reg[62]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_62,
      G => sreg(62),
      GE => '1',
      Q => latch(62)
    );
\ring_osc_gen[62].latch_reg[62]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(61),
      O => inv_out_62
    );
\ring_osc_gen[63].latch_reg[63]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_63,
      G => sreg(63),
      GE => '1',
      Q => latch(63)
    );
\ring_osc_gen[63].latch_reg[63]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(62),
      O => inv_out_63
    );
\ring_osc_gen[64].latch_reg[64]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_64,
      G => \^q\(0),
      GE => '1',
      Q => latch(64)
    );
\ring_osc_gen[64].latch_reg[64]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(63),
      O => inv_out_64
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(49),
      Q => sreg(50)
    );
\sreg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(50),
      Q => sreg(51)
    );
\sreg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(51),
      Q => sreg(52)
    );
\sreg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(52),
      Q => sreg(53)
    );
\sreg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(53),
      Q => sreg(54)
    );
\sreg_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(54),
      Q => sreg(55)
    );
\sreg_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(55),
      Q => sreg(56)
    );
\sreg_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(56),
      Q => sreg(57)
    );
\sreg_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(57),
      Q => sreg(58)
    );
\sreg_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(58),
      Q => sreg(59)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(59),
      Q => sreg(60)
    );
\sreg_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(60),
      Q => sreg(61)
    );
\sreg_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(61),
      Q => sreg(62)
    );
\sreg_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(62),
      Q => sreg(63)
    );
\sreg_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(63),
      Q => \^q\(0)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(64),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized33\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[66]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized33\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized33\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized33\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_51 : STD_LOGIC;
  signal inv_out_52 : STD_LOGIC;
  signal inv_out_53 : STD_LOGIC;
  signal inv_out_54 : STD_LOGIC;
  signal inv_out_55 : STD_LOGIC;
  signal inv_out_56 : STD_LOGIC;
  signal inv_out_57 : STD_LOGIC;
  signal inv_out_58 : STD_LOGIC;
  signal inv_out_59 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_60 : STD_LOGIC;
  signal inv_out_61 : STD_LOGIC;
  signal inv_out_62 : STD_LOGIC;
  signal inv_out_63 : STD_LOGIC;
  signal inv_out_64 : STD_LOGIC;
  signal inv_out_65 : STD_LOGIC;
  signal inv_out_66 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 66 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 65 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[51].latch_reg[51]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[51].latch_reg[51]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[52].latch_reg[52]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[52].latch_reg[52]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[53].latch_reg[53]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[53].latch_reg[53]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[54].latch_reg[54]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[54].latch_reg[54]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[55].latch_reg[55]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[55].latch_reg[55]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[56].latch_reg[56]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[56].latch_reg[56]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[57].latch_reg[57]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[57].latch_reg[57]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[58].latch_reg[58]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[58].latch_reg[58]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[59].latch_reg[59]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[59].latch_reg[59]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[60].latch_reg[60]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[60].latch_reg[60]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[61].latch_reg[61]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[61].latch_reg[61]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[62].latch_reg[62]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[62].latch_reg[62]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[63].latch_reg[63]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[63].latch_reg[63]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[64].latch_reg[64]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[64].latch_reg[64]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[65].latch_reg[65]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[65].latch_reg[65]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[66].latch_reg[66]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[66].latch_reg[66]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(66),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[66]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => sreg(50),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[51].latch_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_51,
      G => sreg(51),
      GE => '1',
      Q => latch(51)
    );
\ring_osc_gen[51].latch_reg[51]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_51
    );
\ring_osc_gen[52].latch_reg[52]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_52,
      G => sreg(52),
      GE => '1',
      Q => latch(52)
    );
\ring_osc_gen[52].latch_reg[52]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(51),
      O => inv_out_52
    );
\ring_osc_gen[53].latch_reg[53]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_53,
      G => sreg(53),
      GE => '1',
      Q => latch(53)
    );
\ring_osc_gen[53].latch_reg[53]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(52),
      O => inv_out_53
    );
\ring_osc_gen[54].latch_reg[54]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_54,
      G => sreg(54),
      GE => '1',
      Q => latch(54)
    );
\ring_osc_gen[54].latch_reg[54]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(53),
      O => inv_out_54
    );
\ring_osc_gen[55].latch_reg[55]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_55,
      G => sreg(55),
      GE => '1',
      Q => latch(55)
    );
\ring_osc_gen[55].latch_reg[55]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(54),
      O => inv_out_55
    );
\ring_osc_gen[56].latch_reg[56]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_56,
      G => sreg(56),
      GE => '1',
      Q => latch(56)
    );
\ring_osc_gen[56].latch_reg[56]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(55),
      O => inv_out_56
    );
\ring_osc_gen[57].latch_reg[57]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_57,
      G => sreg(57),
      GE => '1',
      Q => latch(57)
    );
\ring_osc_gen[57].latch_reg[57]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(56),
      O => inv_out_57
    );
\ring_osc_gen[58].latch_reg[58]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_58,
      G => sreg(58),
      GE => '1',
      Q => latch(58)
    );
\ring_osc_gen[58].latch_reg[58]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(57),
      O => inv_out_58
    );
\ring_osc_gen[59].latch_reg[59]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_59,
      G => sreg(59),
      GE => '1',
      Q => latch(59)
    );
\ring_osc_gen[59].latch_reg[59]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(58),
      O => inv_out_59
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[60].latch_reg[60]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_60,
      G => sreg(60),
      GE => '1',
      Q => latch(60)
    );
\ring_osc_gen[60].latch_reg[60]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(59),
      O => inv_out_60
    );
\ring_osc_gen[61].latch_reg[61]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_61,
      G => sreg(61),
      GE => '1',
      Q => latch(61)
    );
\ring_osc_gen[61].latch_reg[61]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(60),
      O => inv_out_61
    );
\ring_osc_gen[62].latch_reg[62]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_62,
      G => sreg(62),
      GE => '1',
      Q => latch(62)
    );
\ring_osc_gen[62].latch_reg[62]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(61),
      O => inv_out_62
    );
\ring_osc_gen[63].latch_reg[63]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_63,
      G => sreg(63),
      GE => '1',
      Q => latch(63)
    );
\ring_osc_gen[63].latch_reg[63]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(62),
      O => inv_out_63
    );
\ring_osc_gen[64].latch_reg[64]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_64,
      G => sreg(64),
      GE => '1',
      Q => latch(64)
    );
\ring_osc_gen[64].latch_reg[64]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(63),
      O => inv_out_64
    );
\ring_osc_gen[65].latch_reg[65]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_65,
      G => sreg(65),
      GE => '1',
      Q => latch(65)
    );
\ring_osc_gen[65].latch_reg[65]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(64),
      O => inv_out_65
    );
\ring_osc_gen[66].latch_reg[66]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_66,
      G => \^q\(0),
      GE => '1',
      Q => latch(66)
    );
\ring_osc_gen[66].latch_reg[66]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(65),
      O => inv_out_66
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(49),
      Q => sreg(50)
    );
\sreg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(50),
      Q => sreg(51)
    );
\sreg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(51),
      Q => sreg(52)
    );
\sreg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(52),
      Q => sreg(53)
    );
\sreg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(53),
      Q => sreg(54)
    );
\sreg_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(54),
      Q => sreg(55)
    );
\sreg_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(55),
      Q => sreg(56)
    );
\sreg_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(56),
      Q => sreg(57)
    );
\sreg_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(57),
      Q => sreg(58)
    );
\sreg_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(58),
      Q => sreg(59)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(59),
      Q => sreg(60)
    );
\sreg_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(60),
      Q => sreg(61)
    );
\sreg_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(61),
      Q => sreg(62)
    );
\sreg_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(62),
      Q => sreg(63)
    );
\sreg_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(63),
      Q => sreg(64)
    );
\sreg_reg[65]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(64),
      Q => sreg(65)
    );
\sreg_reg[66]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(65),
      Q => \^q\(0)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(66),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized35\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[1]_0\ : out STD_LOGIC;
    \sreg_reg[68]_0\ : out STD_LOGIC;
    \sync_reg[0]_0\ : in STD_LOGIC;
    \sample_sreg[2]_i_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg[2]_i_2_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized35\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized35\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized35\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_51 : STD_LOGIC;
  signal inv_out_52 : STD_LOGIC;
  signal inv_out_53 : STD_LOGIC;
  signal inv_out_54 : STD_LOGIC;
  signal inv_out_55 : STD_LOGIC;
  signal inv_out_56 : STD_LOGIC;
  signal inv_out_57 : STD_LOGIC;
  signal inv_out_58 : STD_LOGIC;
  signal inv_out_59 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_60 : STD_LOGIC;
  signal inv_out_61 : STD_LOGIC;
  signal inv_out_62 : STD_LOGIC;
  signal inv_out_63 : STD_LOGIC;
  signal inv_out_64 : STD_LOGIC;
  signal inv_out_65 : STD_LOGIC;
  signal inv_out_66 : STD_LOGIC;
  signal inv_out_67 : STD_LOGIC;
  signal inv_out_68 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 68 downto 0 );
  signal rnd_o0_in : STD_LOGIC;
  signal sreg : STD_LOGIC_VECTOR ( 67 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[51].latch_reg[51]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[51].latch_reg[51]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[52].latch_reg[52]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[52].latch_reg[52]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[53].latch_reg[53]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[53].latch_reg[53]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[54].latch_reg[54]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[54].latch_reg[54]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[55].latch_reg[55]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[55].latch_reg[55]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[56].latch_reg[56]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[56].latch_reg[56]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[57].latch_reg[57]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[57].latch_reg[57]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[58].latch_reg[58]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[58].latch_reg[58]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[59].latch_reg[59]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[59].latch_reg[59]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[60].latch_reg[60]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[60].latch_reg[60]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[61].latch_reg[61]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[61].latch_reg[61]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[62].latch_reg[62]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[62].latch_reg[62]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[63].latch_reg[63]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[63].latch_reg[63]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[64].latch_reg[64]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[64].latch_reg[64]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[65].latch_reg[65]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[65].latch_reg[65]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[66].latch_reg[66]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[66].latch_reg[66]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[67].latch_reg[67]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[67].latch_reg[67]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[68].latch_reg[68]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[68].latch_reg[68]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(68),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[68]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => sreg(50),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[51].latch_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_51,
      G => sreg(51),
      GE => '1',
      Q => latch(51)
    );
\ring_osc_gen[51].latch_reg[51]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_51
    );
\ring_osc_gen[52].latch_reg[52]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_52,
      G => sreg(52),
      GE => '1',
      Q => latch(52)
    );
\ring_osc_gen[52].latch_reg[52]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(51),
      O => inv_out_52
    );
\ring_osc_gen[53].latch_reg[53]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_53,
      G => sreg(53),
      GE => '1',
      Q => latch(53)
    );
\ring_osc_gen[53].latch_reg[53]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(52),
      O => inv_out_53
    );
\ring_osc_gen[54].latch_reg[54]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_54,
      G => sreg(54),
      GE => '1',
      Q => latch(54)
    );
\ring_osc_gen[54].latch_reg[54]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(53),
      O => inv_out_54
    );
\ring_osc_gen[55].latch_reg[55]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_55,
      G => sreg(55),
      GE => '1',
      Q => latch(55)
    );
\ring_osc_gen[55].latch_reg[55]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(54),
      O => inv_out_55
    );
\ring_osc_gen[56].latch_reg[56]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_56,
      G => sreg(56),
      GE => '1',
      Q => latch(56)
    );
\ring_osc_gen[56].latch_reg[56]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(55),
      O => inv_out_56
    );
\ring_osc_gen[57].latch_reg[57]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_57,
      G => sreg(57),
      GE => '1',
      Q => latch(57)
    );
\ring_osc_gen[57].latch_reg[57]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(56),
      O => inv_out_57
    );
\ring_osc_gen[58].latch_reg[58]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_58,
      G => sreg(58),
      GE => '1',
      Q => latch(58)
    );
\ring_osc_gen[58].latch_reg[58]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(57),
      O => inv_out_58
    );
\ring_osc_gen[59].latch_reg[59]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_59,
      G => sreg(59),
      GE => '1',
      Q => latch(59)
    );
\ring_osc_gen[59].latch_reg[59]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(58),
      O => inv_out_59
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[60].latch_reg[60]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_60,
      G => sreg(60),
      GE => '1',
      Q => latch(60)
    );
\ring_osc_gen[60].latch_reg[60]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(59),
      O => inv_out_60
    );
\ring_osc_gen[61].latch_reg[61]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_61,
      G => sreg(61),
      GE => '1',
      Q => latch(61)
    );
\ring_osc_gen[61].latch_reg[61]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(60),
      O => inv_out_61
    );
\ring_osc_gen[62].latch_reg[62]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_62,
      G => sreg(62),
      GE => '1',
      Q => latch(62)
    );
\ring_osc_gen[62].latch_reg[62]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(61),
      O => inv_out_62
    );
\ring_osc_gen[63].latch_reg[63]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_63,
      G => sreg(63),
      GE => '1',
      Q => latch(63)
    );
\ring_osc_gen[63].latch_reg[63]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(62),
      O => inv_out_63
    );
\ring_osc_gen[64].latch_reg[64]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_64,
      G => sreg(64),
      GE => '1',
      Q => latch(64)
    );
\ring_osc_gen[64].latch_reg[64]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(63),
      O => inv_out_64
    );
\ring_osc_gen[65].latch_reg[65]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_65,
      G => sreg(65),
      GE => '1',
      Q => latch(65)
    );
\ring_osc_gen[65].latch_reg[65]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(64),
      O => inv_out_65
    );
\ring_osc_gen[66].latch_reg[66]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_66,
      G => sreg(66),
      GE => '1',
      Q => latch(66)
    );
\ring_osc_gen[66].latch_reg[66]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(65),
      O => inv_out_66
    );
\ring_osc_gen[67].latch_reg[67]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_67,
      G => sreg(67),
      GE => '1',
      Q => latch(67)
    );
\ring_osc_gen[67].latch_reg[67]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(66),
      O => inv_out_67
    );
\ring_osc_gen[68].latch_reg[68]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_68,
      G => \^q\(0),
      GE => '1',
      Q => latch(68)
    );
\ring_osc_gen[68].latch_reg[68]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(67),
      O => inv_out_68
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sample_sreg[2]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => rnd_o0_in,
      I1 => \sample_sreg[2]_i_2\(0),
      I2 => \sample_sreg[2]_i_2_0\(0),
      I3 => \sample_sreg[2]_i_2_1\(0),
      O => \sync_reg[1]_0\
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(49),
      Q => sreg(50)
    );
\sreg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(50),
      Q => sreg(51)
    );
\sreg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(51),
      Q => sreg(52)
    );
\sreg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(52),
      Q => sreg(53)
    );
\sreg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(53),
      Q => sreg(54)
    );
\sreg_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(54),
      Q => sreg(55)
    );
\sreg_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(55),
      Q => sreg(56)
    );
\sreg_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(56),
      Q => sreg(57)
    );
\sreg_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(57),
      Q => sreg(58)
    );
\sreg_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(58),
      Q => sreg(59)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(59),
      Q => sreg(60)
    );
\sreg_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(60),
      Q => sreg(61)
    );
\sreg_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(61),
      Q => sreg(62)
    );
\sreg_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(62),
      Q => sreg(63)
    );
\sreg_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(63),
      Q => sreg(64)
    );
\sreg_reg[65]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(64),
      Q => sreg(65)
    );
\sreg_reg[66]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(65),
      Q => sreg(66)
    );
\sreg_reg[67]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(66),
      Q => sreg(67)
    );
\sreg_reg[68]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(67),
      Q => \^q\(0)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(68),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => rnd_o0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized37\ is
  port (
    reset_n_0 : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    clk : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized37\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized37\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized37\ is
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_43 : STD_LOGIC;
  signal inv_out_44 : STD_LOGIC;
  signal inv_out_45 : STD_LOGIC;
  signal inv_out_46 : STD_LOGIC;
  signal inv_out_47 : STD_LOGIC;
  signal inv_out_48 : STD_LOGIC;
  signal inv_out_49 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_50 : STD_LOGIC;
  signal inv_out_51 : STD_LOGIC;
  signal inv_out_52 : STD_LOGIC;
  signal inv_out_53 : STD_LOGIC;
  signal inv_out_54 : STD_LOGIC;
  signal inv_out_55 : STD_LOGIC;
  signal inv_out_56 : STD_LOGIC;
  signal inv_out_57 : STD_LOGIC;
  signal inv_out_58 : STD_LOGIC;
  signal inv_out_59 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_60 : STD_LOGIC;
  signal inv_out_61 : STD_LOGIC;
  signal inv_out_62 : STD_LOGIC;
  signal inv_out_63 : STD_LOGIC;
  signal inv_out_64 : STD_LOGIC;
  signal inv_out_65 : STD_LOGIC;
  signal inv_out_66 : STD_LOGIC;
  signal inv_out_67 : STD_LOGIC;
  signal inv_out_68 : STD_LOGIC;
  signal inv_out_69 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_70 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 70 downto 0 );
  signal \^reset_n_0\ : STD_LOGIC;
  signal sreg : STD_LOGIC_VECTOR ( 69 downto 0 );
  signal \sreg_reg_n_0_[70]\ : STD_LOGIC;
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[43].latch_reg[43]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[43].latch_reg[43]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[44].latch_reg[44]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[44].latch_reg[44]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[45].latch_reg[45]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[45].latch_reg[45]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[46].latch_reg[46]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[46].latch_reg[46]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[47].latch_reg[47]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[47].latch_reg[47]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[48].latch_reg[48]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[48].latch_reg[48]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[49].latch_reg[49]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[49].latch_reg[49]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[50].latch_reg[50]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[50].latch_reg[50]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[51].latch_reg[51]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[51].latch_reg[51]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[52].latch_reg[52]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[52].latch_reg[52]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[53].latch_reg[53]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[53].latch_reg[53]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[54].latch_reg[54]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[54].latch_reg[54]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[55].latch_reg[55]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[55].latch_reg[55]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[56].latch_reg[56]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[56].latch_reg[56]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[57].latch_reg[57]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[57].latch_reg[57]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[58].latch_reg[58]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[58].latch_reg[58]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[59].latch_reg[59]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[59].latch_reg[59]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[60].latch_reg[60]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[60].latch_reg[60]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[61].latch_reg[61]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[61].latch_reg[61]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[62].latch_reg[62]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[62].latch_reg[62]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[63].latch_reg[63]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[63].latch_reg[63]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[64].latch_reg[64]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[64].latch_reg[64]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[65].latch_reg[65]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[65].latch_reg[65]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[66].latch_reg[66]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[66].latch_reg[66]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[67].latch_reg[67]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[67].latch_reg[67]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[68].latch_reg[68]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[68].latch_reg[68]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[69].latch_reg[69]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[69].latch_reg[69]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[70].latch_reg[70]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[70].latch_reg[70]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  reset_n_0 <= \^reset_n_0\;
bram_inst_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_n,
      O => \^reset_n_0\
    );
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(70),
      O => inv_out_0
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__17\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__16\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__15\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__14\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => sreg(42),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1__13\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[43].latch_reg[43]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_43,
      G => sreg(43),
      GE => '1',
      Q => latch(43)
    );
\ring_osc_gen[43].latch_reg[43]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_43
    );
\ring_osc_gen[44].latch_reg[44]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_44,
      G => sreg(44),
      GE => '1',
      Q => latch(44)
    );
\ring_osc_gen[44].latch_reg[44]_i_1__12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(43),
      O => inv_out_44
    );
\ring_osc_gen[45].latch_reg[45]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_45,
      G => sreg(45),
      GE => '1',
      Q => latch(45)
    );
\ring_osc_gen[45].latch_reg[45]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(44),
      O => inv_out_45
    );
\ring_osc_gen[46].latch_reg[46]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_46,
      G => sreg(46),
      GE => '1',
      Q => latch(46)
    );
\ring_osc_gen[46].latch_reg[46]_i_1__11\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(45),
      O => inv_out_46
    );
\ring_osc_gen[47].latch_reg[47]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_47,
      G => sreg(47),
      GE => '1',
      Q => latch(47)
    );
\ring_osc_gen[47].latch_reg[47]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(46),
      O => inv_out_47
    );
\ring_osc_gen[48].latch_reg[48]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_48,
      G => sreg(48),
      GE => '1',
      Q => latch(48)
    );
\ring_osc_gen[48].latch_reg[48]_i_1__10\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(47),
      O => inv_out_48
    );
\ring_osc_gen[49].latch_reg[49]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_49,
      G => sreg(49),
      GE => '1',
      Q => latch(49)
    );
\ring_osc_gen[49].latch_reg[49]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(48),
      O => inv_out_49
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[50].latch_reg[50]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_50,
      G => sreg(50),
      GE => '1',
      Q => latch(50)
    );
\ring_osc_gen[50].latch_reg[50]_i_1__9\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(49),
      O => inv_out_50
    );
\ring_osc_gen[51].latch_reg[51]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_51,
      G => sreg(51),
      GE => '1',
      Q => latch(51)
    );
\ring_osc_gen[51].latch_reg[51]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(50),
      O => inv_out_51
    );
\ring_osc_gen[52].latch_reg[52]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_52,
      G => sreg(52),
      GE => '1',
      Q => latch(52)
    );
\ring_osc_gen[52].latch_reg[52]_i_1__8\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(51),
      O => inv_out_52
    );
\ring_osc_gen[53].latch_reg[53]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_53,
      G => sreg(53),
      GE => '1',
      Q => latch(53)
    );
\ring_osc_gen[53].latch_reg[53]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(52),
      O => inv_out_53
    );
\ring_osc_gen[54].latch_reg[54]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_54,
      G => sreg(54),
      GE => '1',
      Q => latch(54)
    );
\ring_osc_gen[54].latch_reg[54]_i_1__7\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(53),
      O => inv_out_54
    );
\ring_osc_gen[55].latch_reg[55]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_55,
      G => sreg(55),
      GE => '1',
      Q => latch(55)
    );
\ring_osc_gen[55].latch_reg[55]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(54),
      O => inv_out_55
    );
\ring_osc_gen[56].latch_reg[56]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_56,
      G => sreg(56),
      GE => '1',
      Q => latch(56)
    );
\ring_osc_gen[56].latch_reg[56]_i_1__6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(55),
      O => inv_out_56
    );
\ring_osc_gen[57].latch_reg[57]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_57,
      G => sreg(57),
      GE => '1',
      Q => latch(57)
    );
\ring_osc_gen[57].latch_reg[57]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(56),
      O => inv_out_57
    );
\ring_osc_gen[58].latch_reg[58]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_58,
      G => sreg(58),
      GE => '1',
      Q => latch(58)
    );
\ring_osc_gen[58].latch_reg[58]_i_1__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(57),
      O => inv_out_58
    );
\ring_osc_gen[59].latch_reg[59]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_59,
      G => sreg(59),
      GE => '1',
      Q => latch(59)
    );
\ring_osc_gen[59].latch_reg[59]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(58),
      O => inv_out_59
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[60].latch_reg[60]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_60,
      G => sreg(60),
      GE => '1',
      Q => latch(60)
    );
\ring_osc_gen[60].latch_reg[60]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(59),
      O => inv_out_60
    );
\ring_osc_gen[61].latch_reg[61]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_61,
      G => sreg(61),
      GE => '1',
      Q => latch(61)
    );
\ring_osc_gen[61].latch_reg[61]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(60),
      O => inv_out_61
    );
\ring_osc_gen[62].latch_reg[62]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_62,
      G => sreg(62),
      GE => '1',
      Q => latch(62)
    );
\ring_osc_gen[62].latch_reg[62]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(61),
      O => inv_out_62
    );
\ring_osc_gen[63].latch_reg[63]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_63,
      G => sreg(63),
      GE => '1',
      Q => latch(63)
    );
\ring_osc_gen[63].latch_reg[63]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(62),
      O => inv_out_63
    );
\ring_osc_gen[64].latch_reg[64]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_64,
      G => sreg(64),
      GE => '1',
      Q => latch(64)
    );
\ring_osc_gen[64].latch_reg[64]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(63),
      O => inv_out_64
    );
\ring_osc_gen[65].latch_reg[65]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_65,
      G => sreg(65),
      GE => '1',
      Q => latch(65)
    );
\ring_osc_gen[65].latch_reg[65]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(64),
      O => inv_out_65
    );
\ring_osc_gen[66].latch_reg[66]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_66,
      G => sreg(66),
      GE => '1',
      Q => latch(66)
    );
\ring_osc_gen[66].latch_reg[66]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(65),
      O => inv_out_66
    );
\ring_osc_gen[67].latch_reg[67]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_67,
      G => sreg(67),
      GE => '1',
      Q => latch(67)
    );
\ring_osc_gen[67].latch_reg[67]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(66),
      O => inv_out_67
    );
\ring_osc_gen[68].latch_reg[68]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_68,
      G => sreg(68),
      GE => '1',
      Q => latch(68)
    );
\ring_osc_gen[68].latch_reg[68]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(67),
      O => inv_out_68
    );
\ring_osc_gen[69].latch_reg[69]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_69,
      G => sreg(69),
      GE => '1',
      Q => latch(69)
    );
\ring_osc_gen[69].latch_reg[69]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(68),
      O => inv_out_69
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[70].latch_reg[70]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_70,
      G => \sreg_reg_n_0_[70]\,
      GE => '1',
      Q => latch(70)
    );
\ring_osc_gen[70].latch_reg[70]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(69),
      O => inv_out_70
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__18\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(41),
      Q => sreg(42)
    );
\sreg_reg[43]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(42),
      Q => sreg(43)
    );
\sreg_reg[44]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(43),
      Q => sreg(44)
    );
\sreg_reg[45]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(44),
      Q => sreg(45)
    );
\sreg_reg[46]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(45),
      Q => sreg(46)
    );
\sreg_reg[47]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(46),
      Q => sreg(47)
    );
\sreg_reg[48]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(47),
      Q => sreg(48)
    );
\sreg_reg[49]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(48),
      Q => sreg(49)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[50]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(49),
      Q => sreg(50)
    );
\sreg_reg[51]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(50),
      Q => sreg(51)
    );
\sreg_reg[52]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(51),
      Q => sreg(52)
    );
\sreg_reg[53]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(52),
      Q => sreg(53)
    );
\sreg_reg[54]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(53),
      Q => sreg(54)
    );
\sreg_reg[55]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(54),
      Q => sreg(55)
    );
\sreg_reg[56]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(55),
      Q => sreg(56)
    );
\sreg_reg[57]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(56),
      Q => sreg(57)
    );
\sreg_reg[58]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(57),
      Q => sreg(58)
    );
\sreg_reg[59]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(58),
      Q => sreg(59)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[60]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(59),
      Q => sreg(60)
    );
\sreg_reg[61]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(60),
      Q => sreg(61)
    );
\sreg_reg[62]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(61),
      Q => sreg(62)
    );
\sreg_reg[63]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(62),
      Q => sreg(63)
    );
\sreg_reg[64]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(63),
      Q => sreg(64)
    );
\sreg_reg[65]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(64),
      Q => sreg(65)
    );
\sreg_reg[66]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(65),
      Q => sreg(66)
    );
\sreg_reg[67]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(66),
      Q => sreg(67)
    );
\sreg_reg[68]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(67),
      Q => sreg(68)
    );
\sreg_reg[69]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(68),
      Q => sreg(69)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[70]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(69),
      Q => \sreg_reg_n_0_[70]\
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => latch(70),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^reset_n_0\,
      D => \sync_reg_n_0_[0]\,
      Q => Q(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized5\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[38]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized5\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized5\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized5\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 38 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 37 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[38]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => \^q\(0),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => \^q\(0)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(38),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized7\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[40]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized7\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized7\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized7\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 40 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[40]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => \^q\(0),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => \^q\(0)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(40),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_top_0_0_neoTRNG_cell__parameterized9\ is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sreg_reg[42]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    \sync_reg[0]_1\ : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized9\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized9\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized9\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_10 : STD_LOGIC;
  signal inv_out_11 : STD_LOGIC;
  signal inv_out_12 : STD_LOGIC;
  signal inv_out_13 : STD_LOGIC;
  signal inv_out_14 : STD_LOGIC;
  signal inv_out_15 : STD_LOGIC;
  signal inv_out_16 : STD_LOGIC;
  signal inv_out_17 : STD_LOGIC;
  signal inv_out_18 : STD_LOGIC;
  signal inv_out_19 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_20 : STD_LOGIC;
  signal inv_out_21 : STD_LOGIC;
  signal inv_out_22 : STD_LOGIC;
  signal inv_out_23 : STD_LOGIC;
  signal inv_out_24 : STD_LOGIC;
  signal inv_out_25 : STD_LOGIC;
  signal inv_out_26 : STD_LOGIC;
  signal inv_out_27 : STD_LOGIC;
  signal inv_out_28 : STD_LOGIC;
  signal inv_out_29 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_30 : STD_LOGIC;
  signal inv_out_31 : STD_LOGIC;
  signal inv_out_32 : STD_LOGIC;
  signal inv_out_33 : STD_LOGIC;
  signal inv_out_34 : STD_LOGIC;
  signal inv_out_35 : STD_LOGIC;
  signal inv_out_36 : STD_LOGIC;
  signal inv_out_37 : STD_LOGIC;
  signal inv_out_38 : STD_LOGIC;
  signal inv_out_39 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_40 : STD_LOGIC;
  signal inv_out_41 : STD_LOGIC;
  signal inv_out_42 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal inv_out_9 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 42 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 41 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[10].latch_reg[10]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[10].latch_reg[10]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[11].latch_reg[11]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[11].latch_reg[11]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[12].latch_reg[12]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[12].latch_reg[12]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[13].latch_reg[13]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[13].latch_reg[13]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[14].latch_reg[14]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[14].latch_reg[14]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[15].latch_reg[15]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[15].latch_reg[15]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[16].latch_reg[16]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[16].latch_reg[16]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[17].latch_reg[17]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[17].latch_reg[17]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[18].latch_reg[18]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[18].latch_reg[18]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[19].latch_reg[19]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[19].latch_reg[19]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[20].latch_reg[20]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[20].latch_reg[20]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[21].latch_reg[21]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[21].latch_reg[21]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[22].latch_reg[22]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[22].latch_reg[22]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[23].latch_reg[23]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[23].latch_reg[23]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[24].latch_reg[24]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[24].latch_reg[24]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[25].latch_reg[25]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[25].latch_reg[25]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[26].latch_reg[26]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[26].latch_reg[26]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[27].latch_reg[27]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[27].latch_reg[27]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[28].latch_reg[28]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[28].latch_reg[28]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[29].latch_reg[29]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[29].latch_reg[29]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[30].latch_reg[30]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[30].latch_reg[30]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[31].latch_reg[31]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[31].latch_reg[31]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[32].latch_reg[32]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[32].latch_reg[32]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[33].latch_reg[33]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[33].latch_reg[33]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[34].latch_reg[34]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[34].latch_reg[34]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[35].latch_reg[35]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[35].latch_reg[35]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[36].latch_reg[36]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[36].latch_reg[36]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[37].latch_reg[37]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[37].latch_reg[37]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[38].latch_reg[38]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[38].latch_reg[38]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[39].latch_reg[39]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[39].latch_reg[39]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[40].latch_reg[40]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[40].latch_reg[40]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[41].latch_reg[41]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[41].latch_reg[41]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[42].latch_reg[42]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[42].latch_reg[42]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[7].latch_reg[7]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[7].latch_reg[7]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[8].latch_reg[8]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[8].latch_reg[8]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[9].latch_reg[9]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[9].latch_reg[9]\ : label is "VCC:GE";
begin
  Q(0) <= \^q\(0);
\ring_osc_gen[0].latch_reg[0]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_0,
      G => sreg(0),
      GE => '1',
      Q => latch(0)
    );
\ring_osc_gen[0].latch_reg[0]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(42),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[42]_0\
    );
\ring_osc_gen[10].latch_reg[10]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_10,
      G => sreg(10),
      GE => '1',
      Q => latch(10)
    );
\ring_osc_gen[10].latch_reg[10]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(9),
      O => inv_out_10
    );
\ring_osc_gen[11].latch_reg[11]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_11,
      G => sreg(11),
      GE => '1',
      Q => latch(11)
    );
\ring_osc_gen[11].latch_reg[11]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(10),
      O => inv_out_11
    );
\ring_osc_gen[12].latch_reg[12]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_12,
      G => sreg(12),
      GE => '1',
      Q => latch(12)
    );
\ring_osc_gen[12].latch_reg[12]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(11),
      O => inv_out_12
    );
\ring_osc_gen[13].latch_reg[13]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_13,
      G => sreg(13),
      GE => '1',
      Q => latch(13)
    );
\ring_osc_gen[13].latch_reg[13]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(12),
      O => inv_out_13
    );
\ring_osc_gen[14].latch_reg[14]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_14,
      G => sreg(14),
      GE => '1',
      Q => latch(14)
    );
\ring_osc_gen[14].latch_reg[14]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(13),
      O => inv_out_14
    );
\ring_osc_gen[15].latch_reg[15]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_15,
      G => sreg(15),
      GE => '1',
      Q => latch(15)
    );
\ring_osc_gen[15].latch_reg[15]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(14),
      O => inv_out_15
    );
\ring_osc_gen[16].latch_reg[16]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_16,
      G => sreg(16),
      GE => '1',
      Q => latch(16)
    );
\ring_osc_gen[16].latch_reg[16]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(15),
      O => inv_out_16
    );
\ring_osc_gen[17].latch_reg[17]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_17,
      G => sreg(17),
      GE => '1',
      Q => latch(17)
    );
\ring_osc_gen[17].latch_reg[17]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(16),
      O => inv_out_17
    );
\ring_osc_gen[18].latch_reg[18]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_18,
      G => sreg(18),
      GE => '1',
      Q => latch(18)
    );
\ring_osc_gen[18].latch_reg[18]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(17),
      O => inv_out_18
    );
\ring_osc_gen[19].latch_reg[19]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_19,
      G => sreg(19),
      GE => '1',
      Q => latch(19)
    );
\ring_osc_gen[19].latch_reg[19]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(18),
      O => inv_out_19
    );
\ring_osc_gen[1].latch_reg[1]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_1,
      G => sreg(1),
      GE => '1',
      Q => latch(1)
    );
\ring_osc_gen[1].latch_reg[1]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(0),
      O => inv_out_1
    );
\ring_osc_gen[20].latch_reg[20]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_20,
      G => sreg(20),
      GE => '1',
      Q => latch(20)
    );
\ring_osc_gen[20].latch_reg[20]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(19),
      O => inv_out_20
    );
\ring_osc_gen[21].latch_reg[21]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_21,
      G => sreg(21),
      GE => '1',
      Q => latch(21)
    );
\ring_osc_gen[21].latch_reg[21]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(20),
      O => inv_out_21
    );
\ring_osc_gen[22].latch_reg[22]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_22,
      G => sreg(22),
      GE => '1',
      Q => latch(22)
    );
\ring_osc_gen[22].latch_reg[22]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(21),
      O => inv_out_22
    );
\ring_osc_gen[23].latch_reg[23]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_23,
      G => sreg(23),
      GE => '1',
      Q => latch(23)
    );
\ring_osc_gen[23].latch_reg[23]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(22),
      O => inv_out_23
    );
\ring_osc_gen[24].latch_reg[24]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_24,
      G => sreg(24),
      GE => '1',
      Q => latch(24)
    );
\ring_osc_gen[24].latch_reg[24]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(23),
      O => inv_out_24
    );
\ring_osc_gen[25].latch_reg[25]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_25,
      G => sreg(25),
      GE => '1',
      Q => latch(25)
    );
\ring_osc_gen[25].latch_reg[25]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(24),
      O => inv_out_25
    );
\ring_osc_gen[26].latch_reg[26]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_26,
      G => sreg(26),
      GE => '1',
      Q => latch(26)
    );
\ring_osc_gen[26].latch_reg[26]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(25),
      O => inv_out_26
    );
\ring_osc_gen[27].latch_reg[27]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_27,
      G => sreg(27),
      GE => '1',
      Q => latch(27)
    );
\ring_osc_gen[27].latch_reg[27]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(26),
      O => inv_out_27
    );
\ring_osc_gen[28].latch_reg[28]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_28,
      G => sreg(28),
      GE => '1',
      Q => latch(28)
    );
\ring_osc_gen[28].latch_reg[28]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(27),
      O => inv_out_28
    );
\ring_osc_gen[29].latch_reg[29]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_29,
      G => sreg(29),
      GE => '1',
      Q => latch(29)
    );
\ring_osc_gen[29].latch_reg[29]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(28),
      O => inv_out_29
    );
\ring_osc_gen[2].latch_reg[2]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_2,
      G => sreg(2),
      GE => '1',
      Q => latch(2)
    );
\ring_osc_gen[2].latch_reg[2]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(1),
      O => inv_out_2
    );
\ring_osc_gen[30].latch_reg[30]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_30,
      G => sreg(30),
      GE => '1',
      Q => latch(30)
    );
\ring_osc_gen[30].latch_reg[30]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(29),
      O => inv_out_30
    );
\ring_osc_gen[31].latch_reg[31]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_31,
      G => sreg(31),
      GE => '1',
      Q => latch(31)
    );
\ring_osc_gen[31].latch_reg[31]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(30),
      O => inv_out_31
    );
\ring_osc_gen[32].latch_reg[32]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_32,
      G => sreg(32),
      GE => '1',
      Q => latch(32)
    );
\ring_osc_gen[32].latch_reg[32]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(31),
      O => inv_out_32
    );
\ring_osc_gen[33].latch_reg[33]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_33,
      G => sreg(33),
      GE => '1',
      Q => latch(33)
    );
\ring_osc_gen[33].latch_reg[33]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(32),
      O => inv_out_33
    );
\ring_osc_gen[34].latch_reg[34]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_34,
      G => sreg(34),
      GE => '1',
      Q => latch(34)
    );
\ring_osc_gen[34].latch_reg[34]_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(33),
      O => inv_out_34
    );
\ring_osc_gen[35].latch_reg[35]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_35,
      G => sreg(35),
      GE => '1',
      Q => latch(35)
    );
\ring_osc_gen[35].latch_reg[35]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(34),
      O => inv_out_35
    );
\ring_osc_gen[36].latch_reg[36]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_36,
      G => sreg(36),
      GE => '1',
      Q => latch(36)
    );
\ring_osc_gen[36].latch_reg[36]_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(35),
      O => inv_out_36
    );
\ring_osc_gen[37].latch_reg[37]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_37,
      G => sreg(37),
      GE => '1',
      Q => latch(37)
    );
\ring_osc_gen[37].latch_reg[37]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(36),
      O => inv_out_37
    );
\ring_osc_gen[38].latch_reg[38]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_38,
      G => sreg(38),
      GE => '1',
      Q => latch(38)
    );
\ring_osc_gen[38].latch_reg[38]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(37),
      O => inv_out_38
    );
\ring_osc_gen[39].latch_reg[39]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_39,
      G => sreg(39),
      GE => '1',
      Q => latch(39)
    );
\ring_osc_gen[39].latch_reg[39]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(38),
      O => inv_out_39
    );
\ring_osc_gen[3].latch_reg[3]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_3,
      G => sreg(3),
      GE => '1',
      Q => latch(3)
    );
\ring_osc_gen[3].latch_reg[3]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(2),
      O => inv_out_3
    );
\ring_osc_gen[40].latch_reg[40]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_40,
      G => sreg(40),
      GE => '1',
      Q => latch(40)
    );
\ring_osc_gen[40].latch_reg[40]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(39),
      O => inv_out_40
    );
\ring_osc_gen[41].latch_reg[41]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_41,
      G => sreg(41),
      GE => '1',
      Q => latch(41)
    );
\ring_osc_gen[41].latch_reg[41]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(40),
      O => inv_out_41
    );
\ring_osc_gen[42].latch_reg[42]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_42,
      G => \^q\(0),
      GE => '1',
      Q => latch(42)
    );
\ring_osc_gen[42].latch_reg[42]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(41),
      O => inv_out_42
    );
\ring_osc_gen[4].latch_reg[4]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_4,
      G => sreg(4),
      GE => '1',
      Q => latch(4)
    );
\ring_osc_gen[4].latch_reg[4]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(3),
      O => inv_out_4
    );
\ring_osc_gen[5].latch_reg[5]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_5,
      G => sreg(5),
      GE => '1',
      Q => latch(5)
    );
\ring_osc_gen[5].latch_reg[5]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(4),
      O => inv_out_5
    );
\ring_osc_gen[6].latch_reg[6]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => sreg(6),
      GE => '1',
      Q => latch(6)
    );
\ring_osc_gen[6].latch_reg[6]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(5),
      O => inv_out_6
    );
\ring_osc_gen[7].latch_reg[7]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_7,
      G => sreg(7),
      GE => '1',
      Q => latch(7)
    );
\ring_osc_gen[7].latch_reg[7]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(6),
      O => inv_out_7
    );
\ring_osc_gen[8].latch_reg[8]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => sreg(8),
      GE => '1',
      Q => latch(8)
    );
\ring_osc_gen[8].latch_reg[8]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(7),
      O => inv_out_8
    );
\ring_osc_gen[9].latch_reg[9]\: unisim.vcomponents.LDCE
    generic map(
      INIT => '0'
    )
        port map (
      CLR => \sync_reg[0]_0\,
      D => inv_out_9,
      G => sreg(9),
      GE => '1',
      Q => latch(9)
    );
\ring_osc_gen[9].latch_reg[9]_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_9
    );
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(9),
      Q => sreg(10)
    );
\sreg_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(10),
      Q => sreg(11)
    );
\sreg_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(11),
      Q => sreg(12)
    );
\sreg_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(12),
      Q => sreg(13)
    );
\sreg_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(13),
      Q => sreg(14)
    );
\sreg_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(14),
      Q => sreg(15)
    );
\sreg_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(15),
      Q => sreg(16)
    );
\sreg_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(16),
      Q => sreg(17)
    );
\sreg_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(17),
      Q => sreg(18)
    );
\sreg_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(18),
      Q => sreg(19)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(19),
      Q => sreg(20)
    );
\sreg_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(20),
      Q => sreg(21)
    );
\sreg_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(21),
      Q => sreg(22)
    );
\sreg_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(22),
      Q => sreg(23)
    );
\sreg_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(23),
      Q => sreg(24)
    );
\sreg_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(24),
      Q => sreg(25)
    );
\sreg_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(25),
      Q => sreg(26)
    );
\sreg_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(26),
      Q => sreg(27)
    );
\sreg_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(27),
      Q => sreg(28)
    );
\sreg_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(28),
      Q => sreg(29)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(29),
      Q => sreg(30)
    );
\sreg_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(30),
      Q => sreg(31)
    );
\sreg_reg[32]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(31),
      Q => sreg(32)
    );
\sreg_reg[33]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(32),
      Q => sreg(33)
    );
\sreg_reg[34]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(33),
      Q => sreg(34)
    );
\sreg_reg[35]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(34),
      Q => sreg(35)
    );
\sreg_reg[36]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(35),
      Q => sreg(36)
    );
\sreg_reg[37]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(36),
      Q => sreg(37)
    );
\sreg_reg[38]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(37),
      Q => sreg(38)
    );
\sreg_reg[39]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(38),
      Q => sreg(39)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[40]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(39),
      Q => sreg(40)
    );
\sreg_reg[41]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(40),
      Q => sreg(41)
    );
\sreg_reg[42]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(41),
      Q => \^q\(0)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(7),
      Q => sreg(8)
    );
\sreg_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => sreg(8),
      Q => sreg(9)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => latch(42),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \sync_reg[0]_1\,
      D => \sync_reg_n_0_[0]\,
      Q => \sync_reg[1]_0\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_top_0_0_neoTRNG is
  port (
    rstb : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg_reg[7]_0\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    sample_en_reg_0 : in STD_LOGIC;
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_top_0_0_neoTRNG : entity is "neoTRNG";
end design_1_top_0_0_neoTRNG;

architecture STRUCTURE of design_1_top_0_0_neoTRNG is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal cell_rnd_19 : STD_LOGIC;
  signal en_o : STD_LOGIC;
  signal \entropy_cell_gen[0].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[10].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[10].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[11].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[11].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[12].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[12].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[12].neoTRNG_cell_inst_n_2\ : STD_LOGIC;
  signal \entropy_cell_gen[13].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[13].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[14].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[14].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[14].neoTRNG_cell_inst_n_2\ : STD_LOGIC;
  signal \entropy_cell_gen[15].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[15].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[16].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[16].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[17].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[17].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[18].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[18].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[18].neoTRNG_cell_inst_n_2\ : STD_LOGIC;
  signal \entropy_cell_gen[1].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[1].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[1].neoTRNG_cell_inst_n_2\ : STD_LOGIC;
  signal \entropy_cell_gen[1].neoTRNG_cell_inst_n_3\ : STD_LOGIC;
  signal \entropy_cell_gen[1].neoTRNG_cell_inst_n_4\ : STD_LOGIC;
  signal \entropy_cell_gen[2].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[2].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[3].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[3].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[4].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[4].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[5].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[5].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[6].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[6].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[7].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[7].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[8].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[8].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[8].neoTRNG_cell_inst_n_2\ : STD_LOGIC;
  signal \entropy_cell_gen[9].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[9].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal rnd_o : STD_LOGIC;
  signal rnd_o11_in : STD_LOGIC;
  signal rnd_o12_in : STD_LOGIC;
  signal rnd_o13_in : STD_LOGIC;
  signal rnd_o14_in : STD_LOGIC;
  signal rnd_o15_in : STD_LOGIC;
  signal rnd_o16_in : STD_LOGIC;
  signal rnd_o1_in : STD_LOGIC;
  signal rnd_o2_in : STD_LOGIC;
  signal rnd_o3_in : STD_LOGIC;
  signal rnd_o5_in : STD_LOGIC;
  signal rnd_o7_in : STD_LOGIC;
  signal rnd_o8_in : STD_LOGIC;
  signal rnd_o9_in : STD_LOGIC;
  signal \^rstb\ : STD_LOGIC;
  signal \sample_cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \sample_cnt[5]_i_2_n_0\ : STD_LOGIC;
  signal \sample_cnt[7]_i_2_n_0\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[6]\ : STD_LOGIC;
  signal sample_en : STD_LOGIC;
  signal \sample_sreg[3]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[4]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[5]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[6]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[7]_i_1_n_0\ : STD_LOGIC;
  signal \^sample_sreg_reg[7]_0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \sample_cnt[0]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \sample_cnt[1]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \sample_cnt[2]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \sample_cnt[4]_i_2\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \sample_cnt[5]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \sample_cnt[6]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \sample_cnt[7]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \sample_sreg[3]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \sample_sreg[4]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \sample_sreg[5]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \sample_sreg[6]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \sample_sreg[7]_i_1\ : label is "soft_lutpair14";
begin
  Q(0) <= \^q\(0);
  rstb <= \^rstb\;
  \sample_sreg_reg[7]_0\(7 downto 0) <= \^sample_sreg_reg[7]_0\(7 downto 0);
\entropy_cell_gen[0].neoTRNG_cell_inst\: entity work.design_1_top_0_0_neoTRNG_cell
     port map (
      Q(0) => en_o,
      clk => clk,
      sample_en => sample_en,
      \sreg_reg[32]_0\ => \entropy_cell_gen[0].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o
    );
\entropy_cell_gen[10].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized19\
     port map (
      Q(0) => \entropy_cell_gen[10].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[0]_0\(0) => \entropy_cell_gen[9].neoTRNG_cell_inst_n_0\,
      \sreg_reg[52]_0\ => \entropy_cell_gen[10].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[9].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o8_in
    );
\entropy_cell_gen[11].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized21\
     port map (
      D(0) => \entropy_cell_gen[10].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[11].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[54]_0\ => \entropy_cell_gen[11].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[10].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o7_in
    );
\entropy_cell_gen[12].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized23\
     port map (
      D(0) => \entropy_cell_gen[11].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[12].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sample_sreg[2]_i_2\(0) => rnd_o5_in,
      \sample_sreg[2]_i_2_0\(0) => rnd_o12_in,
      \sample_sreg[2]_i_2_1\(0) => rnd_o11_in,
      \sreg_reg[56]_0\ => \entropy_cell_gen[12].neoTRNG_cell_inst_n_2\,
      \sync_reg[0]_0\ => \entropy_cell_gen[11].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\ => \entropy_cell_gen[12].neoTRNG_cell_inst_n_1\
    );
\entropy_cell_gen[13].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized25\
     port map (
      D(0) => \entropy_cell_gen[12].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[13].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[58]_0\ => \entropy_cell_gen[13].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[12].neoTRNG_cell_inst_n_2\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o5_in
    );
\entropy_cell_gen[14].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized27\
     port map (
      D(0) => \entropy_cell_gen[13].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[14].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sample_sreg[2]_i_2\(0) => rnd_o3_in,
      \sample_sreg[2]_i_2_0\(0) => rnd_o2_in,
      \sample_sreg[2]_i_2_1\(0) => rnd_o1_in,
      \sreg_reg[60]_0\ => \entropy_cell_gen[14].neoTRNG_cell_inst_n_2\,
      \sync_reg[0]_0\ => \entropy_cell_gen[13].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\ => \entropy_cell_gen[14].neoTRNG_cell_inst_n_1\
    );
\entropy_cell_gen[15].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized29\
     port map (
      D(0) => \entropy_cell_gen[14].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[15].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[62]_0\ => \entropy_cell_gen[15].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[14].neoTRNG_cell_inst_n_2\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o3_in
    );
\entropy_cell_gen[16].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized31\
     port map (
      D(0) => \entropy_cell_gen[15].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[16].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[64]_0\ => \entropy_cell_gen[16].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[15].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o2_in
    );
\entropy_cell_gen[17].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized33\
     port map (
      D(0) => \entropy_cell_gen[16].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[17].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[66]_0\ => \entropy_cell_gen[17].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[16].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o1_in
    );
\entropy_cell_gen[18].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized35\
     port map (
      D(0) => \entropy_cell_gen[17].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[18].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sample_sreg[2]_i_2\(0) => cell_rnd_19,
      \sample_sreg[2]_i_2_0\(0) => rnd_o,
      \sample_sreg[2]_i_2_1\(0) => \^sample_sreg_reg[7]_0\(7),
      \sreg_reg[68]_0\ => \entropy_cell_gen[18].neoTRNG_cell_inst_n_2\,
      \sync_reg[0]_0\ => \entropy_cell_gen[17].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\ => \entropy_cell_gen[18].neoTRNG_cell_inst_n_1\
    );
\entropy_cell_gen[19].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized37\
     port map (
      D(0) => \entropy_cell_gen[18].neoTRNG_cell_inst_n_0\,
      Q(0) => cell_rnd_19,
      clk => clk,
      reset_n => reset_n,
      reset_n_0 => \^rstb\,
      \sync_reg[0]_0\ => \entropy_cell_gen[18].neoTRNG_cell_inst_n_2\
    );
\entropy_cell_gen[1].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized1\
     port map (
      D(2) => \entropy_cell_gen[1].neoTRNG_cell_inst_n_1\,
      D(1) => \entropy_cell_gen[1].neoTRNG_cell_inst_n_2\,
      D(0) => \entropy_cell_gen[1].neoTRNG_cell_inst_n_3\,
      Q(0) => \entropy_cell_gen[1].neoTRNG_cell_inst_n_0\,
      clk => clk,
      sample_en => sample_en,
      \sample_sreg[2]_i_2_0\(0) => rnd_o15_in,
      \sample_sreg[2]_i_2_1\(0) => rnd_o16_in,
      \sample_sreg[2]_i_2_2\(0) => rnd_o13_in,
      \sample_sreg[2]_i_2_3\(0) => rnd_o14_in,
      \sample_sreg_reg[2]\(0) => \^q\(0),
      \sample_sreg_reg[2]_0\(1 downto 0) => \^sample_sreg_reg[7]_0\(1 downto 0),
      \sample_sreg_reg[2]_1\ => \entropy_cell_gen[18].neoTRNG_cell_inst_n_1\,
      \sample_sreg_reg[2]_2\ => \entropy_cell_gen[14].neoTRNG_cell_inst_n_1\,
      \sample_sreg_reg[2]_3\ => \entropy_cell_gen[8].neoTRNG_cell_inst_n_1\,
      \sample_sreg_reg[2]_4\ => \entropy_cell_gen[12].neoTRNG_cell_inst_n_1\,
      \sreg_reg[0]_0\(0) => en_o,
      \sreg_reg[34]_0\ => \entropy_cell_gen[1].neoTRNG_cell_inst_n_4\,
      \sync_reg[0]_0\ => \entropy_cell_gen[0].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\
    );
\entropy_cell_gen[2].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized3\
     port map (
      D(0) => \entropy_cell_gen[1].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[2].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[36]_0\ => \entropy_cell_gen[2].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[1].neoTRNG_cell_inst_n_4\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o16_in
    );
\entropy_cell_gen[3].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized5\
     port map (
      D(0) => \entropy_cell_gen[2].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[3].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[38]_0\ => \entropy_cell_gen[3].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[2].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o15_in
    );
\entropy_cell_gen[4].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized7\
     port map (
      D(0) => \entropy_cell_gen[3].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[4].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[40]_0\ => \entropy_cell_gen[4].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[3].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o14_in
    );
\entropy_cell_gen[5].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized9\
     port map (
      D(0) => \entropy_cell_gen[4].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[5].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[42]_0\ => \entropy_cell_gen[5].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[4].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o13_in
    );
\entropy_cell_gen[6].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized11\
     port map (
      D(0) => \entropy_cell_gen[5].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[6].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[44]_0\ => \entropy_cell_gen[6].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[5].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o12_in
    );
\entropy_cell_gen[7].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized13\
     port map (
      D(0) => \entropy_cell_gen[6].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[7].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[46]_0\ => \entropy_cell_gen[7].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[6].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o11_in
    );
\entropy_cell_gen[8].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized15\
     port map (
      D(0) => \entropy_cell_gen[7].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[8].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sample_sreg[2]_i_2\(0) => rnd_o9_in,
      \sample_sreg[2]_i_2_0\(0) => rnd_o8_in,
      \sample_sreg[2]_i_2_1\(0) => rnd_o7_in,
      \sreg_reg[48]_0\ => \entropy_cell_gen[8].neoTRNG_cell_inst_n_2\,
      \sync_reg[0]_0\ => \entropy_cell_gen[7].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\ => \entropy_cell_gen[8].neoTRNG_cell_inst_n_1\
    );
\entropy_cell_gen[9].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized17\
     port map (
      D(0) => \entropy_cell_gen[8].neoTRNG_cell_inst_n_0\,
      Q(0) => \entropy_cell_gen[9].neoTRNG_cell_inst_n_0\,
      clk => clk,
      \sreg_reg[50]_0\ => \entropy_cell_gen[9].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[8].neoTRNG_cell_inst_n_2\,
      \sync_reg[0]_1\ => \^rstb\,
      \sync_reg[1]_0\(0) => rnd_o9_in
    );
\sample_cnt[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^q\(0),
      I1 => sample_en,
      I2 => \sample_cnt_reg_n_0_[0]\,
      O => p_0_in(0)
    );
\sample_cnt[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0440"
    )
        port map (
      I0 => \^q\(0),
      I1 => sample_en,
      I2 => \sample_cnt_reg_n_0_[1]\,
      I3 => \sample_cnt_reg_n_0_[0]\,
      O => p_0_in(1)
    );
\sample_cnt[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04444000"
    )
        port map (
      I0 => \^q\(0),
      I1 => sample_en,
      I2 => \sample_cnt_reg_n_0_[0]\,
      I3 => \sample_cnt_reg_n_0_[1]\,
      I4 => \sample_cnt_reg_n_0_[2]\,
      O => p_0_in(2)
    );
\sample_cnt[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0444444440000000"
    )
        port map (
      I0 => \^q\(0),
      I1 => sample_en,
      I2 => \sample_cnt_reg_n_0_[1]\,
      I3 => \sample_cnt_reg_n_0_[0]\,
      I4 => \sample_cnt_reg_n_0_[2]\,
      I5 => \sample_cnt_reg_n_0_[3]\,
      O => p_0_in(3)
    );
\sample_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAA80000000"
    )
        port map (
      I0 => \sample_cnt[4]_i_2_n_0\,
      I1 => \sample_cnt_reg_n_0_[2]\,
      I2 => \sample_cnt_reg_n_0_[0]\,
      I3 => \sample_cnt_reg_n_0_[1]\,
      I4 => \sample_cnt_reg_n_0_[3]\,
      I5 => \sample_cnt_reg_n_0_[4]\,
      O => p_0_in(4)
    );
\sample_cnt[4]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => sample_en,
      I1 => \^q\(0),
      O => \sample_cnt[4]_i_2_n_0\
    );
\sample_cnt[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4004"
    )
        port map (
      I0 => \^q\(0),
      I1 => sample_en,
      I2 => \sample_cnt[5]_i_2_n_0\,
      I3 => \sample_cnt_reg_n_0_[5]\,
      O => p_0_in(5)
    );
\sample_cnt[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \sample_cnt_reg_n_0_[3]\,
      I1 => \sample_cnt_reg_n_0_[1]\,
      I2 => \sample_cnt_reg_n_0_[0]\,
      I3 => \sample_cnt_reg_n_0_[2]\,
      I4 => \sample_cnt_reg_n_0_[4]\,
      O => \sample_cnt[5]_i_2_n_0\
    );
\sample_cnt[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0440"
    )
        port map (
      I0 => \^q\(0),
      I1 => sample_en,
      I2 => \sample_cnt[7]_i_2_n_0\,
      I3 => \sample_cnt_reg_n_0_[6]\,
      O => p_0_in(6)
    );
\sample_cnt[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => \^q\(0),
      I1 => sample_en,
      I2 => \sample_cnt[7]_i_2_n_0\,
      I3 => \sample_cnt_reg_n_0_[6]\,
      O => p_0_in(7)
    );
\sample_cnt[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \sample_cnt_reg_n_0_[5]\,
      I1 => \sample_cnt_reg_n_0_[4]\,
      I2 => \sample_cnt_reg_n_0_[2]\,
      I3 => \sample_cnt_reg_n_0_[0]\,
      I4 => \sample_cnt_reg_n_0_[1]\,
      I5 => \sample_cnt_reg_n_0_[3]\,
      O => \sample_cnt[7]_i_2_n_0\
    );
\sample_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => p_0_in(0),
      Q => \sample_cnt_reg_n_0_[0]\
    );
\sample_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => p_0_in(1),
      Q => \sample_cnt_reg_n_0_[1]\
    );
\sample_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => p_0_in(2),
      Q => \sample_cnt_reg_n_0_[2]\
    );
\sample_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => p_0_in(3),
      Q => \sample_cnt_reg_n_0_[3]\
    );
\sample_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => p_0_in(4),
      Q => \sample_cnt_reg_n_0_[4]\
    );
\sample_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => p_0_in(5),
      Q => \sample_cnt_reg_n_0_[5]\
    );
\sample_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => p_0_in(6),
      Q => \sample_cnt_reg_n_0_[6]\
    );
\sample_cnt_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => p_0_in(7),
      Q => \^q\(0)
    );
sample_en_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => sample_en_reg_0,
      Q => sample_en
    );
\sample_sreg[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(2),
      I1 => \^q\(0),
      I2 => sample_en,
      O => \sample_sreg[3]_i_1_n_0\
    );
\sample_sreg[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(3),
      I1 => \^q\(0),
      I2 => sample_en,
      O => \sample_sreg[4]_i_1_n_0\
    );
\sample_sreg[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(4),
      I1 => \^q\(0),
      I2 => sample_en,
      O => \sample_sreg[5]_i_1_n_0\
    );
\sample_sreg[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(5),
      I1 => \^q\(0),
      I2 => sample_en,
      O => \sample_sreg[6]_i_1_n_0\
    );
\sample_sreg[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(6),
      I1 => \^q\(0),
      I2 => sample_en,
      O => \sample_sreg[7]_i_1_n_0\
    );
\sample_sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => \entropy_cell_gen[1].neoTRNG_cell_inst_n_3\,
      Q => \^sample_sreg_reg[7]_0\(0)
    );
\sample_sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => \entropy_cell_gen[1].neoTRNG_cell_inst_n_2\,
      Q => \^sample_sreg_reg[7]_0\(1)
    );
\sample_sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => \entropy_cell_gen[1].neoTRNG_cell_inst_n_1\,
      Q => \^sample_sreg_reg[7]_0\(2)
    );
\sample_sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => \sample_sreg[3]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(3)
    );
\sample_sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => \sample_sreg[4]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(4)
    );
\sample_sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => \sample_sreg[5]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(5)
    );
\sample_sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => \sample_sreg[6]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(6)
    );
\sample_sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => \sample_sreg[7]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_top_0_0_top is
  port (
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    enable_trng : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC;
    bram_full : out STD_LOGIC
  );
  attribute NUM_CELLS : integer;
  attribute NUM_CELLS of design_1_top_0_0_top : entity is 20;
  attribute NUM_INV_START : integer;
  attribute NUM_INV_START of design_1_top_0_0_top : entity is 33;
  attribute NUM_RAW_BITS : integer;
  attribute NUM_RAW_BITS of design_1_top_0_0_top : entity is 128;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_top_0_0_top : entity is "top";
  attribute SIM_MODE : string;
  attribute SIM_MODE of design_1_top_0_0_top : entity is "1'b0";
end design_1_top_0_0_top;

architecture STRUCTURE of design_1_top_0_0_top is
  component design_1_top_0_0_blk_mem_gen_0 is
  port (
    clka : in STD_LOGIC;
    rsta : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    clkb : in STD_LOGIC;
    rstb : in STD_LOGIC;
    enb : in STD_LOGIC;
    web : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addrb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dinb : in STD_LOGIC_VECTOR ( 31 downto 0 );
    doutb : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC
  );
  end component design_1_top_0_0_blk_mem_gen_0;
  signal bram_addrb : STD_LOGIC_VECTOR ( 11 downto 2 );
  signal bram_dinb : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal bram_enb : STD_LOGIC;
  signal bram_web : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal bridge_inst_n_2 : STD_LOGIC;
  signal dinb0 : STD_LOGIC_VECTOR ( 30 downto 24 );
  signal neo_data_out : STD_LOGIC_VECTOR ( 7 to 7 );
  signal neo_inst_n_0 : STD_LOGIC;
  signal neo_valid : STD_LOGIC;
  signal NLW_bram_inst_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  attribute x_core_info : string;
  attribute x_core_info of bram_inst : label is "blk_mem_gen_v8_4_5,Vivado 2022.2";
begin
bram_inst: component design_1_top_0_0_blk_mem_gen_0
     port map (
      addra(31 downto 0) => addra(31 downto 0),
      addrb(31 downto 12) => B"00000000000000000000",
      addrb(11 downto 2) => bram_addrb(11 downto 2),
      addrb(1 downto 0) => B"00",
      clka => clk,
      clkb => clk,
      dina(31 downto 0) => dina(31 downto 0),
      dinb(31 downto 0) => bram_dinb(31 downto 0),
      douta(31 downto 0) => douta(31 downto 0),
      doutb(31 downto 0) => NLW_bram_inst_doutb_UNCONNECTED(31 downto 0),
      ena => ena,
      enb => bram_enb,
      rsta => neo_inst_n_0,
      rsta_busy => rsta_busy,
      rstb => neo_inst_n_0,
      rstb_busy => rstb_busy,
      wea(3 downto 0) => wea(3 downto 0),
      web(3 downto 0) => bram_web(3 downto 0)
    );
bridge_inst: entity work.design_1_top_0_0_dma_to_bram_bridge
     port map (
      Q(0) => neo_valid,
      \addrb_reg[11]_0\(9 downto 0) => bram_addrb(11 downto 2),
      clk => clk,
      \dinb_reg[31]_0\(31 downto 0) => bram_dinb(31 downto 0),
      \dinb_reg[31]_1\(7) => neo_data_out(7),
      \dinb_reg[31]_1\(6 downto 0) => dinb0(30 downto 24),
      enable_trng => enable_trng,
      enable_trng_0 => bridge_inst_n_2,
      enb => bram_enb,
      full_reg_0 => bram_full,
      rstb => neo_inst_n_0,
      \web_reg[3]_0\(3 downto 0) => bram_web(3 downto 0)
    );
neo_inst: entity work.design_1_top_0_0_neoTRNG
     port map (
      Q(0) => neo_valid,
      clk => clk,
      reset_n => reset_n,
      rstb => neo_inst_n_0,
      sample_en_reg_0 => bridge_inst_n_2,
      \sample_sreg_reg[7]_0\(7) => neo_data_out(7),
      \sample_sreg_reg[7]_0\(6 downto 0) => dinb0(30 downto 24)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_top_0_0 is
  port (
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    enable_trng : in STD_LOGIC;
    ena : in STD_LOGIC;
    wea : in STD_LOGIC_VECTOR ( 3 downto 0 );
    addra : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dina : in STD_LOGIC_VECTOR ( 31 downto 0 );
    douta : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rsta_busy : out STD_LOGIC;
    rstb_busy : out STD_LOGIC;
    bram_full : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_top_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_top_0_0 : entity is "design_1_top_0_0,top,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_top_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_top_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_top_0_0 : entity is "top,Vivado 2022.2";
end design_1_top_0_0;

architecture STRUCTURE of design_1_top_0_0 is
  attribute NUM_CELLS : integer;
  attribute NUM_CELLS of inst : label is 20;
  attribute NUM_INV_START : integer;
  attribute NUM_INV_START of inst : label is 33;
  attribute NUM_RAW_BITS : integer;
  attribute NUM_RAW_BITS of inst : label is 128;
  attribute SIM_MODE : string;
  attribute SIM_MODE of inst : label is "1'b0";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_n : signal is "xilinx.com:signal:reset:1.0 reset_n RST";
  attribute X_INTERFACE_PARAMETER of reset_n : signal is "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.design_1_top_0_0_top
     port map (
      addra(31 downto 0) => addra(31 downto 0),
      bram_full => bram_full,
      clk => clk,
      dina(31 downto 0) => dina(31 downto 0),
      douta(31 downto 0) => douta(31 downto 0),
      ena => ena,
      enable_trng => enable_trng,
      reset_n => reset_n,
      rsta_busy => rsta_busy,
      rstb_busy => rstb_busy,
      wea(3 downto 0) => wea(3 downto 0)
    );
end STRUCTURE;
