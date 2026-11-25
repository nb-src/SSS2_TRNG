-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (lin64) Build 3671981 Fri Oct 14 04:59:54 MDT 2022
-- Date        : Wed Nov 25 20:05:31 2026
-- Host        : Victor running 64-bit unknown
-- Command     : write_vhdl -force -mode funcsim
--               /home/nick/uni/SSS/SSS2_TRNG/project_1test_newneotrng/project_1test.gen/sources_1/bd/design_1/ip/design_1_top_0_0/design_1_top_0_0_sim_netlist.vhdl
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
    rstb : out STD_LOGIC;
    full_reg_0 : out STD_LOGIC;
    enable_trng_0 : out STD_LOGIC;
    \dinb_reg[31]_0\ : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \addrb_reg[12]_0\ : out STD_LOGIC_VECTOR ( 12 downto 0 );
    \web_reg[3]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    enable_trng : in STD_LOGIC;
    reset_n : in STD_LOGIC;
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
  signal \addrb[12]_i_1_n_0\ : STD_LOGIC;
  signal address_counter : STD_LOGIC;
  signal \address_counter[0]_i_3_n_0\ : STD_LOGIC;
  signal \address_counter[0]_i_4_n_0\ : STD_LOGIC;
  signal \address_counter[0]_i_5_n_0\ : STD_LOGIC;
  signal \address_counter[0]_i_6_n_0\ : STD_LOGIC;
  signal \address_counter[0]_i_7_n_0\ : STD_LOGIC;
  signal \address_counter[12]_i_2_n_0\ : STD_LOGIC;
  signal \address_counter[4]_i_2_n_0\ : STD_LOGIC;
  signal \address_counter[4]_i_3_n_0\ : STD_LOGIC;
  signal \address_counter[4]_i_4_n_0\ : STD_LOGIC;
  signal \address_counter[4]_i_5_n_0\ : STD_LOGIC;
  signal \address_counter[8]_i_2_n_0\ : STD_LOGIC;
  signal \address_counter[8]_i_3_n_0\ : STD_LOGIC;
  signal \address_counter[8]_i_4_n_0\ : STD_LOGIC;
  signal \address_counter[8]_i_5_n_0\ : STD_LOGIC;
  signal address_counter_reg : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal \address_counter_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \address_counter_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \address_counter_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \address_counter_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \address_counter_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \address_counter_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \address_counter_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \address_counter_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \address_counter_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \address_counter_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \address_counter_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \address_counter_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \address_counter_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \address_counter_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \address_counter_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \address_counter_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \address_counter_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \address_counter_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \address_counter_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \address_counter_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \address_counter_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \address_counter_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \address_counter_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \address_counter_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \address_counter_reg[8]_i_1_n_7\ : STD_LOGIC;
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
  signal full_i_3_n_0 : STD_LOGIC;
  signal full_i_4_n_0 : STD_LOGIC;
  signal full_i_5_n_0 : STD_LOGIC;
  signal \^full_reg_0\ : STD_LOGIC;
  signal \^rstb\ : STD_LOGIC;
  signal \web[0]_i_1_n_0\ : STD_LOGIC;
  signal \web[1]_i_1_n_0\ : STD_LOGIC;
  signal \web[2]_i_1_n_0\ : STD_LOGIC;
  signal \web[3]_i_1_n_0\ : STD_LOGIC;
  signal \NLW_address_counter_reg[12]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_address_counter_reg[12]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "NEXT_BYTE:100,IDLE:001,WRITE:010";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "NEXT_BYTE:100,IDLE:001,WRITE:010";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "NEXT_BYTE:100,IDLE:001,WRITE:010";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \address_counter_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \address_counter_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \address_counter_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \address_counter_reg[8]_i_1\ : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \byte_counter[0]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \byte_counter[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of enb_i_2 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of sample_en_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \web[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \web[1]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \web[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \web[3]_i_1\ : label is "soft_lutpair2";
begin
  full_reg_0 <= \^full_reg_0\;
  rstb <= \^rstb\;
\FSM_onehot_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0AAE0EE"
    )
        port map (
      I0 => byte_counter,
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => \^full_reg_0\,
      I3 => Q(0),
      I4 => \FSM_onehot_state_reg_n_0_[1]\,
      O => \FSM_onehot_state[0]_i_1_n_0\
    );
\FSM_onehot_state[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CECC8E88"
    )
        port map (
      I0 => byte_counter,
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => \^full_reg_0\,
      I3 => Q(0),
      I4 => \FSM_onehot_state_reg_n_0_[1]\,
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
      PRE => \^rstb\,
      Q => \FSM_onehot_state_reg_n_0_[0]\
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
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
      CLR => \^rstb\,
      D => \FSM_onehot_state_reg_n_0_[1]\,
      Q => byte_counter
    );
\addrb[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => \^full_reg_0\,
      I2 => Q(0),
      O => \addrb[12]_i_1_n_0\
    );
\addrb_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(0),
      Q => \addrb_reg[12]_0\(0)
    );
\addrb_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(10),
      Q => \addrb_reg[12]_0\(10)
    );
\addrb_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(11),
      Q => \addrb_reg[12]_0\(11)
    );
\addrb_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(12),
      Q => \addrb_reg[12]_0\(12)
    );
\addrb_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(1),
      Q => \addrb_reg[12]_0\(1)
    );
\addrb_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(2),
      Q => \addrb_reg[12]_0\(2)
    );
\addrb_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(3),
      Q => \addrb_reg[12]_0\(3)
    );
\addrb_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(4),
      Q => \addrb_reg[12]_0\(4)
    );
\addrb_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(5),
      Q => \addrb_reg[12]_0\(5)
    );
\addrb_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(6),
      Q => \addrb_reg[12]_0\(6)
    );
\addrb_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(7),
      Q => \addrb_reg[12]_0\(7)
    );
\addrb_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(8),
      Q => \addrb_reg[12]_0\(8)
    );
\addrb_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \addrb[12]_i_1_n_0\,
      CLR => \^rstb\,
      D => address_counter_reg(9),
      Q => \addrb_reg[12]_0\(9)
    );
\address_counter[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => byte_counter,
      I1 => \byte_counter_reg_n_0_[1]\,
      I2 => \byte_counter_reg_n_0_[0]\,
      O => address_counter
    );
\address_counter[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(0),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[0]_i_3_n_0\
    );
\address_counter[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(3),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[0]_i_4_n_0\
    );
\address_counter[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(2),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[0]_i_5_n_0\
    );
\address_counter[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(1),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[0]_i_6_n_0\
    );
\address_counter[0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1555555555555555"
    )
        port map (
      I0 => address_counter_reg(0),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[0]_i_7_n_0\
    );
\address_counter[12]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(12),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[12]_i_2_n_0\
    );
\address_counter[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(7),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[4]_i_2_n_0\
    );
\address_counter[4]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7F00FF00"
    )
        port map (
      I0 => full_i_3_n_0,
      I1 => address_counter_reg(4),
      I2 => address_counter_reg(5),
      I3 => address_counter_reg(6),
      I4 => full_i_5_n_0,
      O => \address_counter[4]_i_3_n_0\
    );
\address_counter[4]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"70F0F0F0"
    )
        port map (
      I0 => full_i_3_n_0,
      I1 => address_counter_reg(4),
      I2 => address_counter_reg(5),
      I3 => address_counter_reg(6),
      I4 => full_i_5_n_0,
      O => \address_counter[4]_i_4_n_0\
    );
\address_counter[4]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"4CCCCCCC"
    )
        port map (
      I0 => full_i_3_n_0,
      I1 => address_counter_reg(4),
      I2 => address_counter_reg(5),
      I3 => address_counter_reg(6),
      I4 => full_i_5_n_0,
      O => \address_counter[4]_i_5_n_0\
    );
\address_counter[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(11),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[8]_i_2_n_0\
    );
\address_counter[8]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(10),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[8]_i_3_n_0\
    );
\address_counter[8]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(9),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[8]_i_4_n_0\
    );
\address_counter[8]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => address_counter_reg(8),
      I1 => full_i_3_n_0,
      I2 => address_counter_reg(4),
      I3 => address_counter_reg(5),
      I4 => address_counter_reg(6),
      I5 => full_i_5_n_0,
      O => \address_counter[8]_i_5_n_0\
    );
\address_counter_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[0]_i_2_n_7\,
      Q => address_counter_reg(0)
    );
\address_counter_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \address_counter_reg[0]_i_2_n_0\,
      CO(2) => \address_counter_reg[0]_i_2_n_1\,
      CO(1) => \address_counter_reg[0]_i_2_n_2\,
      CO(0) => \address_counter_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \address_counter[0]_i_3_n_0\,
      O(3) => \address_counter_reg[0]_i_2_n_4\,
      O(2) => \address_counter_reg[0]_i_2_n_5\,
      O(1) => \address_counter_reg[0]_i_2_n_6\,
      O(0) => \address_counter_reg[0]_i_2_n_7\,
      S(3) => \address_counter[0]_i_4_n_0\,
      S(2) => \address_counter[0]_i_5_n_0\,
      S(1) => \address_counter[0]_i_6_n_0\,
      S(0) => \address_counter[0]_i_7_n_0\
    );
\address_counter_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[8]_i_1_n_5\,
      Q => address_counter_reg(10)
    );
\address_counter_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[8]_i_1_n_4\,
      Q => address_counter_reg(11)
    );
\address_counter_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[12]_i_1_n_7\,
      Q => address_counter_reg(12)
    );
\address_counter_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \address_counter_reg[8]_i_1_n_0\,
      CO(3 downto 0) => \NLW_address_counter_reg[12]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_address_counter_reg[12]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => \address_counter_reg[12]_i_1_n_7\,
      S(3 downto 1) => B"000",
      S(0) => \address_counter[12]_i_2_n_0\
    );
\address_counter_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[0]_i_2_n_6\,
      Q => address_counter_reg(1)
    );
\address_counter_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[0]_i_2_n_5\,
      Q => address_counter_reg(2)
    );
\address_counter_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[0]_i_2_n_4\,
      Q => address_counter_reg(3)
    );
\address_counter_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[4]_i_1_n_7\,
      Q => address_counter_reg(4)
    );
\address_counter_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \address_counter_reg[0]_i_2_n_0\,
      CO(3) => \address_counter_reg[4]_i_1_n_0\,
      CO(2) => \address_counter_reg[4]_i_1_n_1\,
      CO(1) => \address_counter_reg[4]_i_1_n_2\,
      CO(0) => \address_counter_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \address_counter_reg[4]_i_1_n_4\,
      O(2) => \address_counter_reg[4]_i_1_n_5\,
      O(1) => \address_counter_reg[4]_i_1_n_6\,
      O(0) => \address_counter_reg[4]_i_1_n_7\,
      S(3) => \address_counter[4]_i_2_n_0\,
      S(2) => \address_counter[4]_i_3_n_0\,
      S(1) => \address_counter[4]_i_4_n_0\,
      S(0) => \address_counter[4]_i_5_n_0\
    );
\address_counter_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[4]_i_1_n_6\,
      Q => address_counter_reg(5)
    );
\address_counter_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[4]_i_1_n_5\,
      Q => address_counter_reg(6)
    );
\address_counter_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[4]_i_1_n_4\,
      Q => address_counter_reg(7)
    );
\address_counter_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[8]_i_1_n_7\,
      Q => address_counter_reg(8)
    );
\address_counter_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \address_counter_reg[4]_i_1_n_0\,
      CO(3) => \address_counter_reg[8]_i_1_n_0\,
      CO(2) => \address_counter_reg[8]_i_1_n_1\,
      CO(1) => \address_counter_reg[8]_i_1_n_2\,
      CO(0) => \address_counter_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \address_counter_reg[8]_i_1_n_4\,
      O(2) => \address_counter_reg[8]_i_1_n_5\,
      O(1) => \address_counter_reg[8]_i_1_n_6\,
      O(0) => \address_counter_reg[8]_i_1_n_7\,
      S(3) => \address_counter[8]_i_2_n_0\,
      S(2) => \address_counter[8]_i_3_n_0\,
      S(1) => \address_counter[8]_i_4_n_0\,
      S(0) => \address_counter[8]_i_5_n_0\
    );
\address_counter_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => address_counter,
      CLR => \^rstb\,
      D => \address_counter_reg[8]_i_1_n_6\,
      Q => address_counter_reg(9)
    );
bram_inst_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_n,
      O => \^rstb\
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
      CLR => \^rstb\,
      D => \byte_counter[0]_i_1_n_0\,
      Q => \byte_counter_reg_n_0_[0]\
    );
\byte_counter_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
      D => \byte_counter[1]_i_1_n_0\,
      Q => \byte_counter_reg_n_0_[1]\
    );
\dinb[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020002000200000"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[0]\,
      I1 => \byte_counter_reg_n_0_[1]\,
      I2 => Q(0),
      I3 => \^full_reg_0\,
      I4 => byte_counter,
      I5 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \dinb[15]_i_1_n_0\
    );
\dinb[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020002000200000"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[1]\,
      I1 => \byte_counter_reg_n_0_[0]\,
      I2 => Q(0),
      I3 => \^full_reg_0\,
      I4 => byte_counter,
      I5 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \dinb[23]_i_1_n_0\
    );
\dinb[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0080008000800000"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[1]\,
      I1 => \byte_counter_reg_n_0_[0]\,
      I2 => Q(0),
      I3 => \^full_reg_0\,
      I4 => byte_counter,
      I5 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \dinb[31]_i_1_n_0\
    );
\dinb[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0010001000100000"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[0]\,
      I1 => \byte_counter_reg_n_0_[1]\,
      I2 => Q(0),
      I3 => \^full_reg_0\,
      I4 => byte_counter,
      I5 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \dinb[7]_i_1_n_0\
    );
\dinb_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(0),
      Q => \dinb_reg[31]_0\(0)
    );
\dinb_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(2),
      Q => \dinb_reg[31]_0\(10)
    );
\dinb_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(3),
      Q => \dinb_reg[31]_0\(11)
    );
\dinb_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(4),
      Q => \dinb_reg[31]_0\(12)
    );
\dinb_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(5),
      Q => \dinb_reg[31]_0\(13)
    );
\dinb_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(6),
      Q => \dinb_reg[31]_0\(14)
    );
\dinb_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(7),
      Q => \dinb_reg[31]_0\(15)
    );
\dinb_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(0),
      Q => \dinb_reg[31]_0\(16)
    );
\dinb_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(1),
      Q => \dinb_reg[31]_0\(17)
    );
\dinb_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(2),
      Q => \dinb_reg[31]_0\(18)
    );
\dinb_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(3),
      Q => \dinb_reg[31]_0\(19)
    );
\dinb_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(1),
      Q => \dinb_reg[31]_0\(1)
    );
\dinb_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(4),
      Q => \dinb_reg[31]_0\(20)
    );
\dinb_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(5),
      Q => \dinb_reg[31]_0\(21)
    );
\dinb_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(6),
      Q => \dinb_reg[31]_0\(22)
    );
\dinb_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[23]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(7),
      Q => \dinb_reg[31]_0\(23)
    );
\dinb_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(0),
      Q => \dinb_reg[31]_0\(24)
    );
\dinb_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(1),
      Q => \dinb_reg[31]_0\(25)
    );
\dinb_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(2),
      Q => \dinb_reg[31]_0\(26)
    );
\dinb_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(3),
      Q => \dinb_reg[31]_0\(27)
    );
\dinb_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(4),
      Q => \dinb_reg[31]_0\(28)
    );
\dinb_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(5),
      Q => \dinb_reg[31]_0\(29)
    );
\dinb_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(2),
      Q => \dinb_reg[31]_0\(2)
    );
\dinb_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(6),
      Q => \dinb_reg[31]_0\(30)
    );
\dinb_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[31]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(7),
      Q => \dinb_reg[31]_0\(31)
    );
\dinb_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(3),
      Q => \dinb_reg[31]_0\(3)
    );
\dinb_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(4),
      Q => \dinb_reg[31]_0\(4)
    );
\dinb_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(5),
      Q => \dinb_reg[31]_0\(5)
    );
\dinb_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(6),
      Q => \dinb_reg[31]_0\(6)
    );
\dinb_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[7]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(7),
      Q => \dinb_reg[31]_0\(7)
    );
\dinb_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(0),
      Q => \dinb_reg[31]_0\(8)
    );
\dinb_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \dinb[15]_i_1_n_0\,
      CLR => \^rstb\,
      D => \dinb_reg[31]_1\(1),
      Q => \dinb_reg[31]_0\(9)
    );
enb_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFAAAEAA"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => byte_counter,
      I2 => \^full_reg_0\,
      I3 => Q(0),
      I4 => \FSM_onehot_state_reg_n_0_[0]\,
      O => enb_i_1_n_0
    );
enb_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0C08"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => Q(0),
      I2 => \^full_reg_0\,
      I3 => byte_counter,
      O => enb_i_2_n_0
    );
enb_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => enb_i_1_n_0,
      CLR => \^rstb\,
      D => enb_i_2_n_0,
      Q => enb
    );
full_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF80000000"
    )
        port map (
      I0 => full_i_2_n_0,
      I1 => full_i_3_n_0,
      I2 => full_i_4_n_0,
      I3 => full_i_5_n_0,
      I4 => byte_counter,
      I5 => \^full_reg_0\,
      O => full_i_1_n_0
    );
full_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[0]\,
      I1 => \byte_counter_reg_n_0_[1]\,
      O => full_i_2_n_0
    );
full_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => address_counter_reg(1),
      I1 => address_counter_reg(0),
      I2 => address_counter_reg(3),
      I3 => address_counter_reg(2),
      O => full_i_3_n_0
    );
full_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => address_counter_reg(6),
      I1 => address_counter_reg(5),
      I2 => address_counter_reg(4),
      O => full_i_4_n_0
    );
full_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => address_counter_reg(10),
      I1 => address_counter_reg(12),
      I2 => address_counter_reg(11),
      I3 => address_counter_reg(9),
      I4 => address_counter_reg(7),
      I5 => address_counter_reg(8),
      O => full_i_5_n_0
    );
full_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => \^rstb\,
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
      I0 => \byte_counter_reg_n_0_[0]\,
      I1 => \byte_counter_reg_n_0_[1]\,
      I2 => byte_counter,
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \web[0]_i_1_n_0\
    );
\web[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4440"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[1]\,
      I1 => \byte_counter_reg_n_0_[0]\,
      I2 => byte_counter,
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \web[1]_i_1_n_0\
    );
\web[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4440"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[0]\,
      I1 => \byte_counter_reg_n_0_[1]\,
      I2 => byte_counter,
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \web[2]_i_1_n_0\
    );
\web[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8880"
    )
        port map (
      I0 => \byte_counter_reg_n_0_[0]\,
      I1 => \byte_counter_reg_n_0_[1]\,
      I2 => byte_counter,
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \web[3]_i_1_n_0\
    );
\web_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => enb_i_1_n_0,
      CLR => \^rstb\,
      D => \web[0]_i_1_n_0\,
      Q => \web_reg[3]_0\(0)
    );
\web_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => enb_i_1_n_0,
      CLR => \^rstb\,
      D => \web[1]_i_1_n_0\,
      Q => \web_reg[3]_0\(1)
    );
\web_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => enb_i_1_n_0,
      CLR => \^rstb\,
      D => \web[2]_i_1_n_0\,
      Q => \web_reg[3]_0\(2)
    );
\web_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => enb_i_1_n_0,
      CLR => \^rstb\,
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
    \sreg_reg[4]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    sample_en : in STD_LOGIC;
    clk : in STD_LOGIC;
    rstb : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_top_0_0_neoTRNG_cell : entity is "neoTRNG_cell";
end design_1_top_0_0_neoTRNG_cell;

architecture STRUCTURE of design_1_top_0_0_neoTRNG_cell is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \ring_osc_gen[0].latch_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal sreg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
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
      I0 => latch(4),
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
      O => \sreg_reg[4]_0\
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
      G => \^q\(0),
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
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sample_en,
      Q => sreg(0)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(3),
      Q => \^q\(0)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => latch(4),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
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
    \sreg_reg[6]_0\ : out STD_LOGIC;
    \sync_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    clk : in STD_LOGIC;
    rstb : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized1\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized1\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized1\ is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[3].latch_reg[3]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[3].latch_reg[3]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[4].latch_reg[4]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[4].latch_reg[4]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[5].latch_reg[5]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[5].latch_reg[5]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[6].latch_reg[6]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[6].latch_reg[6]\ : label is "VCC:GE";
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
      I0 => latch(6),
      O => inv_out_0
    );
\ring_osc_gen[0].latch_reg[0]_i_2__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => \sreg_reg[6]_0\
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
      CLR => \sync_reg[0]_0\,
      D => inv_out_6,
      G => \^q\(0),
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
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(5),
      Q => \^q\(0)
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => latch(6),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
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
    debias_state0 : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sync_reg[0]_0\ : in STD_LOGIC;
    debias_state : in STD_LOGIC;
    clk : in STD_LOGIC;
    rstb : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_top_0_0_neoTRNG_cell__parameterized3\ : entity is "neoTRNG_cell";
end \design_1_top_0_0_neoTRNG_cell__parameterized3\;

architecture STRUCTURE of \design_1_top_0_0_neoTRNG_cell__parameterized3\ is
  signal cell_en_out_2 : STD_LOGIC;
  signal inv_out_0 : STD_LOGIC;
  signal inv_out_1 : STD_LOGIC;
  signal inv_out_2 : STD_LOGIC;
  signal inv_out_3 : STD_LOGIC;
  signal inv_out_4 : STD_LOGIC;
  signal inv_out_5 : STD_LOGIC;
  signal inv_out_6 : STD_LOGIC;
  signal inv_out_7 : STD_LOGIC;
  signal inv_out_8 : STD_LOGIC;
  signal latch : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal sreg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \sync_reg_n_0_[0]\ : STD_LOGIC;
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[0].latch_reg[0]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[0].latch_reg[0]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[1].latch_reg[1]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[1].latch_reg[1]\ : label is "VCC:GE";
  attribute XILINX_LEGACY_PRIM of \ring_osc_gen[2].latch_reg[2]\ : label is "LDC";
  attribute XILINX_TRANSFORM_PINMAP of \ring_osc_gen[2].latch_reg[2]\ : label is "VCC:GE";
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
begin
debias_state_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => cell_en_out_2,
      I1 => debias_state,
      O => debias_state0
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
\ring_osc_gen[0].latch_reg[0]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => latch(8),
      O => inv_out_0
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
      CLR => \sync_reg[0]_0\,
      D => inv_out_8,
      G => cell_en_out_2,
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
\sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => D(0),
      Q => sreg(0)
    );
\sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(0),
      Q => sreg(1)
    );
\sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(1),
      Q => sreg(2)
    );
\sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(2),
      Q => sreg(3)
    );
\sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(3),
      Q => sreg(4)
    );
\sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(4),
      Q => sreg(5)
    );
\sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(5),
      Q => sreg(6)
    );
\sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(6),
      Q => sreg(7)
    );
\sreg_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sreg(7),
      Q => cell_en_out_2
    );
\sync_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => latch(8),
      Q => \sync_reg_n_0_[0]\
    );
\sync_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => \sync_reg_n_0_[0]\,
      Q => Q(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_top_0_0_neoTRNG is
  port (
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sample_sreg_reg[7]_0\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    sample_en_reg_0 : in STD_LOGIC;
    clk : in STD_LOGIC;
    rstb : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_top_0_0_neoTRNG : entity is "neoTRNG";
end design_1_top_0_0_neoTRNG;

architecture STRUCTURE of design_1_top_0_0_neoTRNG is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal cell_rnd_1 : STD_LOGIC;
  signal cell_rnd_2 : STD_LOGIC;
  signal \debias_sreg_reg_n_0_[0]\ : STD_LOGIC;
  signal \debias_sreg_reg_n_0_[1]\ : STD_LOGIC;
  signal debias_state : STD_LOGIC;
  signal debias_state0 : STD_LOGIC;
  signal en_o : STD_LOGIC;
  signal \entropy_cell_gen[0].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \entropy_cell_gen[1].neoTRNG_cell_inst_n_0\ : STD_LOGIC;
  signal \entropy_cell_gen[1].neoTRNG_cell_inst_n_1\ : STD_LOGIC;
  signal \p_1_out__0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal rnd_o : STD_LOGIC;
  signal \sample_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \sample_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \sample_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \sample_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \sample_cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \sample_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal sample_en : STD_LOGIC;
  signal sample_sreg : STD_LOGIC;
  signal \sample_sreg[0]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[1]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[2]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[3]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[4]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[5]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[6]_i_1_n_0\ : STD_LOGIC;
  signal \sample_sreg[7]_i_2_n_0\ : STD_LOGIC;
  signal \^sample_sreg_reg[7]_0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \sample_cnt[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \sample_cnt[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \sample_cnt[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \sample_sreg[0]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \sample_sreg[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \sample_sreg[3]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \sample_sreg[4]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \sample_sreg[5]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \sample_sreg[6]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \sample_sreg[7]_i_2\ : label is "soft_lutpair8";
begin
  Q(0) <= \^q\(0);
  \sample_sreg_reg[7]_0\(7 downto 0) <= \^sample_sreg_reg[7]_0\(7 downto 0);
\debias_sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => \p_1_out__0\(0),
      Q => \debias_sreg_reg_n_0_[0]\
    );
\debias_sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => \debias_sreg_reg_n_0_[0]\,
      Q => \debias_sreg_reg_n_0_[1]\
    );
debias_state_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => debias_state0,
      Q => debias_state
    );
\entropy_cell_gen[0].neoTRNG_cell_inst\: entity work.design_1_top_0_0_neoTRNG_cell
     port map (
      Q(0) => en_o,
      clk => clk,
      rstb => rstb,
      sample_en => sample_en,
      \sreg_reg[4]_0\ => \entropy_cell_gen[0].neoTRNG_cell_inst_n_1\,
      \sync_reg[1]_0\(0) => rnd_o
    );
\entropy_cell_gen[1].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized1\
     port map (
      D(0) => en_o,
      Q(0) => \entropy_cell_gen[1].neoTRNG_cell_inst_n_0\,
      clk => clk,
      rstb => rstb,
      \sreg_reg[6]_0\ => \entropy_cell_gen[1].neoTRNG_cell_inst_n_1\,
      \sync_reg[0]_0\ => \entropy_cell_gen[0].neoTRNG_cell_inst_n_1\,
      \sync_reg[1]_0\(0) => cell_rnd_1
    );
\entropy_cell_gen[2].neoTRNG_cell_inst\: entity work.\design_1_top_0_0_neoTRNG_cell__parameterized3\
     port map (
      D(0) => \entropy_cell_gen[1].neoTRNG_cell_inst_n_0\,
      Q(0) => cell_rnd_2,
      clk => clk,
      debias_state => debias_state,
      debias_state0 => debias_state0,
      rstb => rstb,
      \sync_reg[0]_0\ => \entropy_cell_gen[1].neoTRNG_cell_inst_n_1\
    );
p_1_out: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => cell_rnd_1,
      I1 => rnd_o,
      I2 => cell_rnd_2,
      O => \p_1_out__0\(0)
    );
\sample_cnt[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \sample_cnt_reg_n_0_[0]\,
      I1 => sample_en,
      I2 => \^q\(0),
      O => \sample_cnt[0]_i_1_n_0\
    );
\sample_cnt[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0060"
    )
        port map (
      I0 => \sample_cnt_reg_n_0_[1]\,
      I1 => \sample_cnt_reg_n_0_[0]\,
      I2 => sample_en,
      I3 => \^q\(0),
      O => \sample_cnt[1]_i_1_n_0\
    );
\sample_cnt[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00006A00"
    )
        port map (
      I0 => \sample_cnt_reg_n_0_[2]\,
      I1 => \sample_cnt_reg_n_0_[1]\,
      I2 => \sample_cnt_reg_n_0_[0]\,
      I3 => sample_en,
      I4 => \^q\(0),
      O => \sample_cnt[2]_i_1_n_0\
    );
\sample_cnt[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000006AAA0000"
    )
        port map (
      I0 => \sample_cnt_reg_n_0_[3]\,
      I1 => \sample_cnt_reg_n_0_[2]\,
      I2 => \sample_cnt_reg_n_0_[0]\,
      I3 => \sample_cnt_reg_n_0_[1]\,
      I4 => sample_en,
      I5 => \^q\(0),
      O => \sample_cnt[3]_i_1_n_0\
    );
\sample_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000080000000"
    )
        port map (
      I0 => \sample_cnt_reg_n_0_[3]\,
      I1 => \sample_cnt_reg_n_0_[1]\,
      I2 => \sample_cnt_reg_n_0_[0]\,
      I3 => \sample_cnt_reg_n_0_[2]\,
      I4 => sample_en,
      I5 => \^q\(0),
      O => \sample_cnt[4]_i_1_n_0\
    );
\sample_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_cnt[0]_i_1_n_0\,
      Q => \sample_cnt_reg_n_0_[0]\
    );
\sample_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_cnt[1]_i_1_n_0\,
      Q => \sample_cnt_reg_n_0_[1]\
    );
\sample_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_cnt[2]_i_1_n_0\,
      Q => \sample_cnt_reg_n_0_[2]\
    );
\sample_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_cnt[3]_i_1_n_0\,
      Q => \sample_cnt_reg_n_0_[3]\
    );
\sample_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_cnt[4]_i_1_n_0\,
      Q => \^q\(0)
    );
sample_en_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rstb,
      D => sample_en_reg_0,
      Q => sample_en
    );
\sample_sreg[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0060"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(7),
      I1 => \debias_sreg_reg_n_0_[0]\,
      I2 => sample_en,
      I3 => \^q\(0),
      O => \sample_sreg[0]_i_1_n_0\
    );
\sample_sreg[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00009600"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(0),
      I1 => \debias_sreg_reg_n_0_[0]\,
      I2 => \^sample_sreg_reg[7]_0\(7),
      I3 => sample_en,
      I4 => \^q\(0),
      O => \sample_sreg[1]_i_1_n_0\
    );
\sample_sreg[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00009600"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(1),
      I1 => \debias_sreg_reg_n_0_[0]\,
      I2 => \^sample_sreg_reg[7]_0\(7),
      I3 => sample_en,
      I4 => \^q\(0),
      O => \sample_sreg[2]_i_1_n_0\
    );
\sample_sreg[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(2),
      I1 => sample_en,
      I2 => \^q\(0),
      O => \sample_sreg[3]_i_1_n_0\
    );
\sample_sreg[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(3),
      I1 => sample_en,
      I2 => \^q\(0),
      O => \sample_sreg[4]_i_1_n_0\
    );
\sample_sreg[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(4),
      I1 => sample_en,
      I2 => \^q\(0),
      O => \sample_sreg[5]_i_1_n_0\
    );
\sample_sreg[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(5),
      I1 => sample_en,
      I2 => \^q\(0),
      O => \sample_sreg[6]_i_1_n_0\
    );
\sample_sreg[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DFFDDDDD"
    )
        port map (
      I0 => sample_en,
      I1 => \^q\(0),
      I2 => \debias_sreg_reg_n_0_[0]\,
      I3 => \debias_sreg_reg_n_0_[1]\,
      I4 => debias_state,
      O => sample_sreg
    );
\sample_sreg[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^sample_sreg_reg[7]_0\(6),
      I1 => sample_en,
      I2 => \^q\(0),
      O => \sample_sreg[7]_i_2_n_0\
    );
\sample_sreg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_sreg[0]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(0)
    );
\sample_sreg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_sreg[1]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(1)
    );
\sample_sreg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_sreg[2]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(2)
    );
\sample_sreg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_sreg[3]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(3)
    );
\sample_sreg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_sreg[4]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(4)
    );
\sample_sreg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_sreg[5]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(5)
    );
\sample_sreg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_sreg[6]_i_1_n_0\,
      Q => \^sample_sreg_reg[7]_0\(6)
    );
\sample_sreg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => sample_sreg,
      CLR => rstb,
      D => \sample_sreg[7]_i_2_n_0\,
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
  attribute NUM_CELLS of design_1_top_0_0_top : entity is 3;
  attribute NUM_INV_START : integer;
  attribute NUM_INV_START of design_1_top_0_0_top : entity is 5;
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
  signal bram_addrb : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal bram_dinb : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal bram_enb : STD_LOGIC;
  signal bram_web : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal bridge_inst_n_1 : STD_LOGIC;
  signal bridge_inst_n_3 : STD_LOGIC;
  signal neo_data_out : STD_LOGIC_VECTOR ( 7 to 7 );
  signal neo_valid : STD_LOGIC;
  signal sample_sreg : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal NLW_bram_inst_doutb_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  attribute x_core_info : string;
  attribute x_core_info of bram_inst : label is "blk_mem_gen_v8_4_5,Vivado 2022.2";
begin
bram_inst: component design_1_top_0_0_blk_mem_gen_0
     port map (
      addra(31 downto 0) => addra(31 downto 0),
      addrb(31 downto 13) => B"0000000000000000000",
      addrb(12 downto 0) => bram_addrb(12 downto 0),
      clka => clk,
      clkb => clk,
      dina(31 downto 0) => dina(31 downto 0),
      dinb(31 downto 0) => bram_dinb(31 downto 0),
      douta(31 downto 0) => douta(31 downto 0),
      doutb(31 downto 0) => NLW_bram_inst_doutb_UNCONNECTED(31 downto 0),
      ena => ena,
      enb => bram_enb,
      rsta => bridge_inst_n_1,
      rsta_busy => rsta_busy,
      rstb => bridge_inst_n_1,
      rstb_busy => rstb_busy,
      wea(3 downto 0) => wea(3 downto 0),
      web(3 downto 0) => bram_web(3 downto 0)
    );
bridge_inst: entity work.design_1_top_0_0_dma_to_bram_bridge
     port map (
      Q(0) => neo_valid,
      \addrb_reg[12]_0\(12 downto 0) => bram_addrb(12 downto 0),
      clk => clk,
      \dinb_reg[31]_0\(31 downto 0) => bram_dinb(31 downto 0),
      \dinb_reg[31]_1\(7) => neo_data_out(7),
      \dinb_reg[31]_1\(6 downto 0) => sample_sreg(6 downto 0),
      enable_trng => enable_trng,
      enable_trng_0 => bridge_inst_n_3,
      enb => bram_enb,
      full_reg_0 => bram_full,
      reset_n => reset_n,
      rstb => bridge_inst_n_1,
      \web_reg[3]_0\(3 downto 0) => bram_web(3 downto 0)
    );
neo_inst: entity work.design_1_top_0_0_neoTRNG
     port map (
      Q(0) => neo_valid,
      clk => clk,
      rstb => bridge_inst_n_1,
      sample_en_reg_0 => bridge_inst_n_3,
      \sample_sreg_reg[7]_0\(7) => neo_data_out(7),
      \sample_sreg_reg[7]_0\(6 downto 0) => sample_sreg(6 downto 0)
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
  attribute NUM_CELLS of inst : label is 3;
  attribute NUM_INV_START : integer;
  attribute NUM_INV_START of inst : label is 5;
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
