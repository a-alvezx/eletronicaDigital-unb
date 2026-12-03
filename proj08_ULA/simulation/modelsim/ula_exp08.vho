-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "12/02/2026 08:33:43"

-- 
-- Device: Altera EP4CE6F17C8 Package FBGA256
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	ula_exp08 IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	key1 : IN std_logic;
	key2 : IN std_logic;
	key3 : IN std_logic;
	led0 : BUFFER std_logic;
	led1 : BUFFER std_logic;
	led2 : BUFFER std_logic;
	led3 : BUFFER std_logic;
	dig : BUFFER std_logic_vector(7 DOWNTO 0);
	sel : BUFFER std_logic_vector(5 DOWNTO 0)
	);
END ula_exp08;

-- Design Ports Information
-- led0	=>  Location: PIN_E10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led1	=>  Location: PIN_F9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led2	=>  Location: PIN_C9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led3	=>  Location: PIN_D9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[0]	=>  Location: PIN_R14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[1]	=>  Location: PIN_N16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[2]	=>  Location: PIN_P16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[3]	=>  Location: PIN_T15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[4]	=>  Location: PIN_P15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[5]	=>  Location: PIN_N12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[6]	=>  Location: PIN_N15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig[7]	=>  Location: PIN_R16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sel[0]	=>  Location: PIN_M11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sel[1]	=>  Location: PIN_P11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sel[2]	=>  Location: PIN_N11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sel[3]	=>  Location: PIN_M10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sel[4]	=>  Location: PIN_P9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sel[5]	=>  Location: PIN_N9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key2	=>  Location: PIN_M16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_N13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key1	=>  Location: PIN_M15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- key3	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF ula_exp08 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_key1 : std_logic;
SIGNAL ww_key2 : std_logic;
SIGNAL ww_key3 : std_logic;
SIGNAL ww_led0 : std_logic;
SIGNAL ww_led1 : std_logic;
SIGNAL ww_led2 : std_logic;
SIGNAL ww_led3 : std_logic;
SIGNAL ww_dig : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_sel : std_logic_vector(5 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \led0~output_o\ : std_logic;
SIGNAL \led1~output_o\ : std_logic;
SIGNAL \led2~output_o\ : std_logic;
SIGNAL \led3~output_o\ : std_logic;
SIGNAL \dig[0]~output_o\ : std_logic;
SIGNAL \dig[1]~output_o\ : std_logic;
SIGNAL \dig[2]~output_o\ : std_logic;
SIGNAL \dig[3]~output_o\ : std_logic;
SIGNAL \dig[4]~output_o\ : std_logic;
SIGNAL \dig[5]~output_o\ : std_logic;
SIGNAL \dig[6]~output_o\ : std_logic;
SIGNAL \dig[7]~output_o\ : std_logic;
SIGNAL \sel[0]~output_o\ : std_logic;
SIGNAL \sel[1]~output_o\ : std_logic;
SIGNAL \sel[2]~output_o\ : std_logic;
SIGNAL \sel[3]~output_o\ : std_logic;
SIGNAL \sel[4]~output_o\ : std_logic;
SIGNAL \sel[5]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \key2~input_o\ : std_logic;
SIGNAL \anterior2~0_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \Add3~0_combout\ : std_logic;
SIGNAL \Add3~1\ : std_logic;
SIGNAL \Add3~2_combout\ : std_logic;
SIGNAL \Add3~3\ : std_logic;
SIGNAL \Add3~4_combout\ : std_logic;
SIGNAL \Add3~5\ : std_logic;
SIGNAL \Add3~6_combout\ : std_logic;
SIGNAL \Add3~7\ : std_logic;
SIGNAL \Add3~8_combout\ : std_logic;
SIGNAL \Add3~9\ : std_logic;
SIGNAL \Add3~10_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \Add3~11\ : std_logic;
SIGNAL \Add3~12_combout\ : std_logic;
SIGNAL \contador~6_combout\ : std_logic;
SIGNAL \Add3~13\ : std_logic;
SIGNAL \Add3~14_combout\ : std_logic;
SIGNAL \Add3~15\ : std_logic;
SIGNAL \Add3~16_combout\ : std_logic;
SIGNAL \Add3~17\ : std_logic;
SIGNAL \Add3~18_combout\ : std_logic;
SIGNAL \contador~5_combout\ : std_logic;
SIGNAL \Add3~19\ : std_logic;
SIGNAL \Add3~20_combout\ : std_logic;
SIGNAL \Add3~21\ : std_logic;
SIGNAL \Add3~22_combout\ : std_logic;
SIGNAL \Add3~23\ : std_logic;
SIGNAL \Add3~24_combout\ : std_logic;
SIGNAL \Add3~25\ : std_logic;
SIGNAL \Add3~26_combout\ : std_logic;
SIGNAL \Add3~27\ : std_logic;
SIGNAL \Add3~28_combout\ : std_logic;
SIGNAL \contador~4_combout\ : std_logic;
SIGNAL \Add3~29\ : std_logic;
SIGNAL \Add3~30_combout\ : std_logic;
SIGNAL \Add3~31\ : std_logic;
SIGNAL \Add3~32_combout\ : std_logic;
SIGNAL \contador~3_combout\ : std_logic;
SIGNAL \Add3~33\ : std_logic;
SIGNAL \Add3~34_combout\ : std_logic;
SIGNAL \contador~2_combout\ : std_logic;
SIGNAL \Add3~35\ : std_logic;
SIGNAL \Add3~36_combout\ : std_logic;
SIGNAL \contador~1_combout\ : std_logic;
SIGNAL \Add3~37\ : std_logic;
SIGNAL \Add3~38_combout\ : std_logic;
SIGNAL \contador~0_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal0~3_combout\ : std_logic;
SIGNAL \Equal0~4_combout\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \Equal0~5_combout\ : std_logic;
SIGNAL \Equal0~6_combout\ : std_logic;
SIGNAL \anterior2~q\ : std_logic;
SIGNAL \B[0]~4_combout\ : std_logic;
SIGNAL \B[1]~0_combout\ : std_logic;
SIGNAL \B[1]~3_combout\ : std_logic;
SIGNAL \B[2]~2_combout\ : std_logic;
SIGNAL \B[3]~1_combout\ : std_logic;
SIGNAL \key1~input_o\ : std_logic;
SIGNAL \anterior1~0_combout\ : std_logic;
SIGNAL \anterior1~q\ : std_logic;
SIGNAL \A[0]~4_combout\ : std_logic;
SIGNAL \A[1]~0_combout\ : std_logic;
SIGNAL \A[1]~3_combout\ : std_logic;
SIGNAL \A[2]~2_combout\ : std_logic;
SIGNAL \A[3]~1_combout\ : std_logic;
SIGNAL \unidade|Add1~1\ : std_logic;
SIGNAL \unidade|Add1~3\ : std_logic;
SIGNAL \unidade|Add1~5\ : std_logic;
SIGNAL \unidade|Add1~7\ : std_logic;
SIGNAL \unidade|Add1~8_combout\ : std_logic;
SIGNAL \key3~input_o\ : std_logic;
SIGNAL \anterior3~0_combout\ : std_logic;
SIGNAL \anterior3~q\ : std_logic;
SIGNAL \SS[1]~0_combout\ : std_logic;
SIGNAL \SS[0]~1_combout\ : std_logic;
SIGNAL \SS[1]~2_combout\ : std_logic;
SIGNAL \unidade|soma_5b[0]~1\ : std_logic;
SIGNAL \unidade|soma_5b[1]~3\ : std_logic;
SIGNAL \unidade|soma_5b[2]~5\ : std_logic;
SIGNAL \unidade|soma_5b[3]~7\ : std_logic;
SIGNAL \unidade|Add0~0_combout\ : std_logic;
SIGNAL \unidade|Mux4~0_combout\ : std_logic;
SIGNAL \unidade|Add1~6_combout\ : std_logic;
SIGNAL \unidade|Mux5~1_combout\ : std_logic;
SIGNAL \unidade|soma_5b[3]~6_combout\ : std_logic;
SIGNAL \unidade|Mux5~0_combout\ : std_logic;
SIGNAL \unidade|Mux5~2_combout\ : std_logic;
SIGNAL \Mux34~0_combout\ : std_logic;
SIGNAL \Mux13~0_combout\ : std_logic;
SIGNAL \unidade|Add1~2_combout\ : std_logic;
SIGNAL \unidade|soma_5b[1]~2_combout\ : std_logic;
SIGNAL \unidade|Mux2~0_combout\ : std_logic;
SIGNAL \unidade|Mux2~1_combout\ : std_logic;
SIGNAL \unidade|Mux0~0_combout\ : std_logic;
SIGNAL \unidade|Mux0~1_combout\ : std_logic;
SIGNAL \unidade|Mux1~0_combout\ : std_logic;
SIGNAL \unidade|soma_5b[2]~4_combout\ : std_logic;
SIGNAL \unidade|Add1~4_combout\ : std_logic;
SIGNAL \unidade|Mux1~1_combout\ : std_logic;
SIGNAL \unidade|soma_5b[0]~0_combout\ : std_logic;
SIGNAL \unidade|Mux3~0_combout\ : std_logic;
SIGNAL \unidade|Add1~0_combout\ : std_logic;
SIGNAL \unidade|Mux3~1_combout\ : std_logic;
SIGNAL \Mux41~0_combout\ : std_logic;
SIGNAL \Mux20~0_combout\ : std_logic;
SIGNAL \indice[0]~2_combout\ : std_logic;
SIGNAL \Add8~1_cout\ : std_logic;
SIGNAL \Add8~2_combout\ : std_logic;
SIGNAL \Add8~3\ : std_logic;
SIGNAL \Add8~4_combout\ : std_logic;
SIGNAL \Add8~5\ : std_logic;
SIGNAL \Add8~6_combout\ : std_logic;
SIGNAL \contador_scan~5_combout\ : std_logic;
SIGNAL \Add8~7\ : std_logic;
SIGNAL \Add8~8_combout\ : std_logic;
SIGNAL \Add8~9\ : std_logic;
SIGNAL \Add8~10_combout\ : std_logic;
SIGNAL \contador_scan~4_combout\ : std_logic;
SIGNAL \Add8~11\ : std_logic;
SIGNAL \Add8~12_combout\ : std_logic;
SIGNAL \Add8~13\ : std_logic;
SIGNAL \Add8~14_combout\ : std_logic;
SIGNAL \contador_scan~3_combout\ : std_logic;
SIGNAL \Add8~15\ : std_logic;
SIGNAL \Add8~16_combout\ : std_logic;
SIGNAL \contador_scan~2_combout\ : std_logic;
SIGNAL \Add8~17\ : std_logic;
SIGNAL \Add8~18_combout\ : std_logic;
SIGNAL \Add8~19\ : std_logic;
SIGNAL \Add8~20_combout\ : std_logic;
SIGNAL \Add8~21\ : std_logic;
SIGNAL \Add8~22_combout\ : std_logic;
SIGNAL \Add8~23\ : std_logic;
SIGNAL \Add8~24_combout\ : std_logic;
SIGNAL \Add8~25\ : std_logic;
SIGNAL \Add8~26_combout\ : std_logic;
SIGNAL \contador_scan~1_combout\ : std_logic;
SIGNAL \Add8~27\ : std_logic;
SIGNAL \Add8~28_combout\ : std_logic;
SIGNAL \contador_scan~0_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \Equal1~3_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \Equal1~2_combout\ : std_logic;
SIGNAL \Equal1~4_combout\ : std_logic;
SIGNAL \indice~0_combout\ : std_logic;
SIGNAL \indice~1_combout\ : std_logic;
SIGNAL \Mux48~1_combout\ : std_logic;
SIGNAL \Mux48~2_combout\ : std_logic;
SIGNAL \Mux27~0_combout\ : std_logic;
SIGNAL \Mux6~0_combout\ : std_logic;
SIGNAL \Mux48~0_combout\ : std_logic;
SIGNAL \Mux48~3_combout\ : std_logic;
SIGNAL \Mux26~0_combout\ : std_logic;
SIGNAL \Mux5~0_combout\ : std_logic;
SIGNAL \Mux47~0_combout\ : std_logic;
SIGNAL \Mux40~0_combout\ : std_logic;
SIGNAL \Mux19~0_combout\ : std_logic;
SIGNAL \Mux47~1_combout\ : std_logic;
SIGNAL \Mux12~0_combout\ : std_logic;
SIGNAL \Mux33~0_combout\ : std_logic;
SIGNAL \Mux47~2_combout\ : std_logic;
SIGNAL \Mux47~3_combout\ : std_logic;
SIGNAL \Mux46~0_combout\ : std_logic;
SIGNAL \Mux46~1_combout\ : std_logic;
SIGNAL \Mux18~0_combout\ : std_logic;
SIGNAL \Mux39~0_combout\ : std_logic;
SIGNAL \Mux46~2_combout\ : std_logic;
SIGNAL \Mux32~0_combout\ : std_logic;
SIGNAL \Mux11~0_combout\ : std_logic;
SIGNAL \Mux46~3_combout\ : std_logic;
SIGNAL \Mux46~4_combout\ : std_logic;
SIGNAL \Mux45~0_combout\ : std_logic;
SIGNAL \Mux45~1_combout\ : std_logic;
SIGNAL \Mux45~2_combout\ : std_logic;
SIGNAL \Mux45~3_combout\ : std_logic;
SIGNAL \Mux45~4_combout\ : std_logic;
SIGNAL \Mux45~5_combout\ : std_logic;
SIGNAL \Mux45~6_combout\ : std_logic;
SIGNAL \Mux44~1_combout\ : std_logic;
SIGNAL \Mux44~0_combout\ : std_logic;
SIGNAL \Mux44~2_combout\ : std_logic;
SIGNAL \Mux44~3_combout\ : std_logic;
SIGNAL \Mux44~4_combout\ : std_logic;
SIGNAL \Mux22~0_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Mux43~0_combout\ : std_logic;
SIGNAL \Mux29~0_combout\ : std_logic;
SIGNAL \Mux8~0_combout\ : std_logic;
SIGNAL \Mux36~0_combout\ : std_logic;
SIGNAL \Mux15~0_combout\ : std_logic;
SIGNAL \Mux43~1_combout\ : std_logic;
SIGNAL \Mux43~2_combout\ : std_logic;
SIGNAL \Mux43~3_combout\ : std_logic;
SIGNAL \Mux7~0_combout\ : std_logic;
SIGNAL \Mux42~0_combout\ : std_logic;
SIGNAL \Mux35~0_combout\ : std_logic;
SIGNAL \Mux28~0_combout\ : std_logic;
SIGNAL \Mux42~2_combout\ : std_logic;
SIGNAL \Mux14~0_combout\ : std_logic;
SIGNAL \Mux42~1_combout\ : std_logic;
SIGNAL \Mux42~3_combout\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \Mux21~0_combout\ : std_logic;
SIGNAL \Mux42~4_combout\ : std_logic;
SIGNAL \Mux42~5_combout\ : std_logic;
SIGNAL \Mux42~6_combout\ : std_logic;
SIGNAL \Decoder0~0_combout\ : std_logic;
SIGNAL \Decoder0~1_combout\ : std_logic;
SIGNAL \Decoder0~2_combout\ : std_logic;
SIGNAL \Decoder0~3_combout\ : std_logic;
SIGNAL \Decoder0~4_combout\ : std_logic;
SIGNAL \Decoder0~5_combout\ : std_logic;
SIGNAL indice : std_logic_vector(2 DOWNTO 0);
SIGNAL contador_scan : std_logic_vector(15 DOWNTO 0);
SIGNAL contador : std_logic_vector(19 DOWNTO 0);
SIGNAL SS : std_logic_vector(1 DOWNTO 0);
SIGNAL B : std_logic_vector(3 DOWNTO 0);
SIGNAL A : std_logic_vector(3 DOWNTO 0);
SIGNAL \unidade|ALT_INV_Mux5~2_combout\ : std_logic;
SIGNAL \ALT_INV_Decoder0~5_combout\ : std_logic;
SIGNAL \ALT_INV_Decoder0~4_combout\ : std_logic;
SIGNAL \ALT_INV_Decoder0~3_combout\ : std_logic;
SIGNAL \ALT_INV_Decoder0~2_combout\ : std_logic;
SIGNAL \ALT_INV_Decoder0~1_combout\ : std_logic;
SIGNAL \ALT_INV_Decoder0~0_combout\ : std_logic;

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_key1 <= key1;
ww_key2 <= key2;
ww_key3 <= key3;
led0 <= ww_led0;
led1 <= ww_led1;
led2 <= ww_led2;
led3 <= ww_led3;
dig <= ww_dig;
sel <= ww_sel;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
\unidade|ALT_INV_Mux5~2_combout\ <= NOT \unidade|Mux5~2_combout\;
\ALT_INV_Decoder0~5_combout\ <= NOT \Decoder0~5_combout\;
\ALT_INV_Decoder0~4_combout\ <= NOT \Decoder0~4_combout\;
\ALT_INV_Decoder0~3_combout\ <= NOT \Decoder0~3_combout\;
\ALT_INV_Decoder0~2_combout\ <= NOT \Decoder0~2_combout\;
\ALT_INV_Decoder0~1_combout\ <= NOT \Decoder0~1_combout\;
\ALT_INV_Decoder0~0_combout\ <= NOT \Decoder0~0_combout\;

-- Location: IOOBUF_X28_Y24_N23
\led0~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \unidade|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \led0~output_o\);

-- Location: IOOBUF_X23_Y24_N16
\led1~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \unidade|ALT_INV_Mux5~2_combout\,
	devoe => ww_devoe,
	o => \led1~output_o\);

-- Location: IOOBUF_X18_Y24_N9
\led2~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => SS(1),
	devoe => ww_devoe,
	o => \led2~output_o\);

-- Location: IOOBUF_X18_Y24_N16
\led3~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => SS(0),
	devoe => ww_devoe,
	o => \led3~output_o\);

-- Location: IOOBUF_X30_Y0_N2
\dig[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux48~3_combout\,
	devoe => ww_devoe,
	o => \dig[0]~output_o\);

-- Location: IOOBUF_X34_Y7_N23
\dig[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux47~3_combout\,
	devoe => ww_devoe,
	o => \dig[1]~output_o\);

-- Location: IOOBUF_X34_Y5_N23
\dig[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux46~4_combout\,
	devoe => ww_devoe,
	o => \dig[2]~output_o\);

-- Location: IOOBUF_X30_Y0_N9
\dig[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux45~6_combout\,
	devoe => ww_devoe,
	o => \dig[3]~output_o\);

-- Location: IOOBUF_X34_Y4_N16
\dig[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux44~4_combout\,
	devoe => ww_devoe,
	o => \dig[4]~output_o\);

-- Location: IOOBUF_X32_Y0_N2
\dig[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux43~3_combout\,
	devoe => ww_devoe,
	o => \dig[5]~output_o\);

-- Location: IOOBUF_X34_Y7_N16
\dig[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux42~6_combout\,
	devoe => ww_devoe,
	o => \dig[6]~output_o\);

-- Location: IOOBUF_X34_Y5_N16
\dig[7]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \dig[7]~output_o\);

-- Location: IOOBUF_X32_Y0_N9
\sel[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Decoder0~0_combout\,
	devoe => ww_devoe,
	o => \sel[0]~output_o\);

-- Location: IOOBUF_X28_Y0_N23
\sel[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Decoder0~1_combout\,
	devoe => ww_devoe,
	o => \sel[1]~output_o\);

-- Location: IOOBUF_X30_Y0_N23
\sel[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Decoder0~2_combout\,
	devoe => ww_devoe,
	o => \sel[2]~output_o\);

-- Location: IOOBUF_X28_Y0_N2
\sel[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Decoder0~3_combout\,
	devoe => ww_devoe,
	o => \sel[3]~output_o\);

-- Location: IOOBUF_X25_Y0_N2
\sel[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Decoder0~4_combout\,
	devoe => ww_devoe,
	o => \sel[4]~output_o\);

-- Location: IOOBUF_X21_Y0_N16
\sel[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Decoder0~5_combout\,
	devoe => ww_devoe,
	o => \sel[5]~output_o\);

-- Location: IOIBUF_X0_Y11_N8
\clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G2
\clk~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: IOIBUF_X34_Y12_N22
\key2~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key2,
	o => \key2~input_o\);

-- Location: LCCOMB_X22_Y10_N28
\anterior2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \anterior2~0_combout\ = !\key2~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key2~input_o\,
	combout => \anterior2~0_combout\);

-- Location: IOIBUF_X34_Y2_N22
\reset~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: LCCOMB_X21_Y11_N12
\Add3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~0_combout\ = contador(0) $ (VCC)
-- \Add3~1\ = CARRY(contador(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(0),
	datad => VCC,
	combout => \Add3~0_combout\,
	cout => \Add3~1\);

-- Location: FF_X21_Y11_N13
\contador[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~0_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(0));

-- Location: LCCOMB_X21_Y11_N14
\Add3~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~2_combout\ = (contador(1) & (!\Add3~1\)) # (!contador(1) & ((\Add3~1\) # (GND)))
-- \Add3~3\ = CARRY((!\Add3~1\) # (!contador(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(1),
	datad => VCC,
	cin => \Add3~1\,
	combout => \Add3~2_combout\,
	cout => \Add3~3\);

-- Location: FF_X21_Y11_N15
\contador[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~2_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(1));

-- Location: LCCOMB_X21_Y11_N16
\Add3~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~4_combout\ = (contador(2) & (\Add3~3\ $ (GND))) # (!contador(2) & (!\Add3~3\ & VCC))
-- \Add3~5\ = CARRY((contador(2) & !\Add3~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(2),
	datad => VCC,
	cin => \Add3~3\,
	combout => \Add3~4_combout\,
	cout => \Add3~5\);

-- Location: FF_X21_Y11_N17
\contador[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~4_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(2));

-- Location: LCCOMB_X21_Y11_N18
\Add3~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~6_combout\ = (contador(3) & (!\Add3~5\)) # (!contador(3) & ((\Add3~5\) # (GND)))
-- \Add3~7\ = CARRY((!\Add3~5\) # (!contador(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(3),
	datad => VCC,
	cin => \Add3~5\,
	combout => \Add3~6_combout\,
	cout => \Add3~7\);

-- Location: FF_X21_Y11_N19
\contador[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~6_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(3));

-- Location: LCCOMB_X21_Y11_N20
\Add3~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~8_combout\ = (contador(4) & (\Add3~7\ $ (GND))) # (!contador(4) & (!\Add3~7\ & VCC))
-- \Add3~9\ = CARRY((contador(4) & !\Add3~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(4),
	datad => VCC,
	cin => \Add3~7\,
	combout => \Add3~8_combout\,
	cout => \Add3~9\);

-- Location: FF_X21_Y11_N21
\contador[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~8_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(4));

-- Location: LCCOMB_X21_Y11_N22
\Add3~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~10_combout\ = (contador(5) & (!\Add3~9\)) # (!contador(5) & ((\Add3~9\) # (GND)))
-- \Add3~11\ = CARRY((!\Add3~9\) # (!contador(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(5),
	datad => VCC,
	cin => \Add3~9\,
	combout => \Add3~10_combout\,
	cout => \Add3~11\);

-- Location: FF_X21_Y11_N23
\contador[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~10_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(5));

-- Location: LCCOMB_X21_Y11_N4
\Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (contador(5) & (contador(2) & (contador(4) & contador(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(5),
	datab => contador(2),
	datac => contador(4),
	datad => contador(3),
	combout => \Equal0~0_combout\);

-- Location: LCCOMB_X21_Y11_N24
\Add3~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~12_combout\ = (contador(6) & (\Add3~11\ $ (GND))) # (!contador(6) & (!\Add3~11\ & VCC))
-- \Add3~13\ = CARRY((contador(6) & !\Add3~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(6),
	datad => VCC,
	cin => \Add3~11\,
	combout => \Add3~12_combout\,
	cout => \Add3~13\);

-- Location: LCCOMB_X21_Y11_N0
\contador~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador~6_combout\ = (\Add3~12_combout\ & ((!\Equal0~5_combout\) # (!\Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~0_combout\,
	datac => \Equal0~5_combout\,
	datad => \Add3~12_combout\,
	combout => \contador~6_combout\);

-- Location: FF_X21_Y11_N1
\contador[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador~6_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(6));

-- Location: LCCOMB_X21_Y11_N26
\Add3~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~14_combout\ = (contador(7) & (!\Add3~13\)) # (!contador(7) & ((\Add3~13\) # (GND)))
-- \Add3~15\ = CARRY((!\Add3~13\) # (!contador(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(7),
	datad => VCC,
	cin => \Add3~13\,
	combout => \Add3~14_combout\,
	cout => \Add3~15\);

-- Location: FF_X21_Y11_N27
\contador[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~14_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(7));

-- Location: LCCOMB_X21_Y11_N28
\Add3~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~16_combout\ = (contador(8) & (\Add3~15\ $ (GND))) # (!contador(8) & (!\Add3~15\ & VCC))
-- \Add3~17\ = CARRY((contador(8) & !\Add3~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(8),
	datad => VCC,
	cin => \Add3~15\,
	combout => \Add3~16_combout\,
	cout => \Add3~17\);

-- Location: FF_X21_Y11_N29
\contador[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~16_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(8));

-- Location: LCCOMB_X21_Y11_N30
\Add3~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~18_combout\ = (contador(9) & (!\Add3~17\)) # (!contador(9) & ((\Add3~17\) # (GND)))
-- \Add3~19\ = CARRY((!\Add3~17\) # (!contador(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(9),
	datad => VCC,
	cin => \Add3~17\,
	combout => \Add3~18_combout\,
	cout => \Add3~19\);

-- Location: LCCOMB_X21_Y11_N10
\contador~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador~5_combout\ = (\Add3~18_combout\ & ((!\Equal0~5_combout\) # (!\Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add3~18_combout\,
	datab => \Equal0~0_combout\,
	datac => \Equal0~5_combout\,
	combout => \contador~5_combout\);

-- Location: FF_X21_Y11_N11
\contador[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador~5_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(9));

-- Location: LCCOMB_X21_Y10_N0
\Add3~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~20_combout\ = (contador(10) & (\Add3~19\ $ (GND))) # (!contador(10) & (!\Add3~19\ & VCC))
-- \Add3~21\ = CARRY((contador(10) & !\Add3~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(10),
	datad => VCC,
	cin => \Add3~19\,
	combout => \Add3~20_combout\,
	cout => \Add3~21\);

-- Location: FF_X21_Y10_N1
\contador[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~20_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(10));

-- Location: LCCOMB_X21_Y10_N2
\Add3~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~22_combout\ = (contador(11) & (!\Add3~21\)) # (!contador(11) & ((\Add3~21\) # (GND)))
-- \Add3~23\ = CARRY((!\Add3~21\) # (!contador(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(11),
	datad => VCC,
	cin => \Add3~21\,
	combout => \Add3~22_combout\,
	cout => \Add3~23\);

-- Location: FF_X21_Y10_N3
\contador[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~22_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(11));

-- Location: LCCOMB_X21_Y10_N4
\Add3~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~24_combout\ = (contador(12) & (\Add3~23\ $ (GND))) # (!contador(12) & (!\Add3~23\ & VCC))
-- \Add3~25\ = CARRY((contador(12) & !\Add3~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(12),
	datad => VCC,
	cin => \Add3~23\,
	combout => \Add3~24_combout\,
	cout => \Add3~25\);

-- Location: FF_X21_Y10_N5
\contador[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~24_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(12));

-- Location: LCCOMB_X21_Y10_N6
\Add3~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~26_combout\ = (contador(13) & (!\Add3~25\)) # (!contador(13) & ((\Add3~25\) # (GND)))
-- \Add3~27\ = CARRY((!\Add3~25\) # (!contador(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(13),
	datad => VCC,
	cin => \Add3~25\,
	combout => \Add3~26_combout\,
	cout => \Add3~27\);

-- Location: FF_X21_Y10_N7
\contador[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~26_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(13));

-- Location: LCCOMB_X21_Y10_N8
\Add3~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~28_combout\ = (contador(14) & (\Add3~27\ $ (GND))) # (!contador(14) & (!\Add3~27\ & VCC))
-- \Add3~29\ = CARRY((contador(14) & !\Add3~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(14),
	datad => VCC,
	cin => \Add3~27\,
	combout => \Add3~28_combout\,
	cout => \Add3~29\);

-- Location: LCCOMB_X21_Y10_N22
\contador~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador~4_combout\ = (\Add3~28_combout\ & ((!\Equal0~5_combout\) # (!\Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \Add3~28_combout\,
	datac => \Equal0~5_combout\,
	combout => \contador~4_combout\);

-- Location: FF_X21_Y10_N23
\contador[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador~4_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(14));

-- Location: LCCOMB_X21_Y10_N10
\Add3~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~30_combout\ = (contador(15) & (!\Add3~29\)) # (!contador(15) & ((\Add3~29\) # (GND)))
-- \Add3~31\ = CARRY((!\Add3~29\) # (!contador(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(15),
	datad => VCC,
	cin => \Add3~29\,
	combout => \Add3~30_combout\,
	cout => \Add3~31\);

-- Location: FF_X21_Y10_N11
\contador[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add3~30_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(15));

-- Location: LCCOMB_X21_Y10_N12
\Add3~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~32_combout\ = (contador(16) & (\Add3~31\ $ (GND))) # (!contador(16) & (!\Add3~31\ & VCC))
-- \Add3~33\ = CARRY((contador(16) & !\Add3~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(16),
	datad => VCC,
	cin => \Add3~31\,
	combout => \Add3~32_combout\,
	cout => \Add3~33\);

-- Location: LCCOMB_X22_Y10_N26
\contador~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador~3_combout\ = (\Add3~32_combout\ & ((!\Equal0~0_combout\) # (!\Equal0~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~5_combout\,
	datac => \Equal0~0_combout\,
	datad => \Add3~32_combout\,
	combout => \contador~3_combout\);

-- Location: FF_X22_Y10_N27
\contador[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador~3_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(16));

-- Location: LCCOMB_X21_Y10_N14
\Add3~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~34_combout\ = (contador(17) & (!\Add3~33\)) # (!contador(17) & ((\Add3~33\) # (GND)))
-- \Add3~35\ = CARRY((!\Add3~33\) # (!contador(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador(17),
	datad => VCC,
	cin => \Add3~33\,
	combout => \Add3~34_combout\,
	cout => \Add3~35\);

-- Location: LCCOMB_X21_Y10_N20
\contador~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador~2_combout\ = (\Add3~34_combout\ & ((!\Equal0~5_combout\) # (!\Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \Add3~34_combout\,
	datac => \Equal0~5_combout\,
	combout => \contador~2_combout\);

-- Location: FF_X21_Y10_N21
\contador[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador~2_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(17));

-- Location: LCCOMB_X21_Y10_N16
\Add3~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~36_combout\ = (contador(18) & (\Add3~35\ $ (GND))) # (!contador(18) & (!\Add3~35\ & VCC))
-- \Add3~37\ = CARRY((contador(18) & !\Add3~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador(18),
	datad => VCC,
	cin => \Add3~35\,
	combout => \Add3~36_combout\,
	cout => \Add3~37\);

-- Location: LCCOMB_X21_Y10_N26
\contador~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador~1_combout\ = (\Add3~36_combout\ & ((!\Equal0~5_combout\) # (!\Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datac => \Equal0~5_combout\,
	datad => \Add3~36_combout\,
	combout => \contador~1_combout\);

-- Location: FF_X21_Y10_N27
\contador[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador~1_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(18));

-- Location: LCCOMB_X21_Y10_N18
\Add3~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add3~38_combout\ = \Add3~37\ $ (contador(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => contador(19),
	cin => \Add3~37\,
	combout => \Add3~38_combout\);

-- Location: LCCOMB_X21_Y10_N24
\contador~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador~0_combout\ = (\Add3~38_combout\ & ((!\Equal0~5_combout\) # (!\Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datac => \Equal0~5_combout\,
	datad => \Add3~38_combout\,
	combout => \contador~0_combout\);

-- Location: FF_X21_Y10_N25
\contador[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador~0_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador(19));

-- Location: LCCOMB_X22_Y10_N12
\Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = (contador(18) & (contador(19) & (contador(1) & contador(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(18),
	datab => contador(19),
	datac => contador(1),
	datad => contador(0),
	combout => \Equal0~1_combout\);

-- Location: LCCOMB_X21_Y10_N30
\Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~3_combout\ = (!contador(13) & (!contador(11) & (!contador(12) & !contador(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(13),
	datab => contador(11),
	datac => contador(12),
	datad => contador(10),
	combout => \Equal0~3_combout\);

-- Location: LCCOMB_X21_Y11_N2
\Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~4_combout\ = (contador(9) & (!contador(6) & (!contador(7) & !contador(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(9),
	datab => contador(6),
	datac => contador(7),
	datad => contador(8),
	combout => \Equal0~4_combout\);

-- Location: LCCOMB_X21_Y10_N28
\Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = (!contador(15) & (contador(17) & (contador(14) & contador(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(15),
	datab => contador(17),
	datac => contador(14),
	datad => contador(16),
	combout => \Equal0~2_combout\);

-- Location: LCCOMB_X22_Y10_N20
\Equal0~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~5_combout\ = (\Equal0~1_combout\ & (\Equal0~3_combout\ & (\Equal0~4_combout\ & \Equal0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~1_combout\,
	datab => \Equal0~3_combout\,
	datac => \Equal0~4_combout\,
	datad => \Equal0~2_combout\,
	combout => \Equal0~5_combout\);

-- Location: LCCOMB_X22_Y10_N18
\Equal0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~6_combout\ = (\Equal0~0_combout\ & \Equal0~5_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal0~0_combout\,
	datad => \Equal0~5_combout\,
	combout => \Equal0~6_combout\);

-- Location: FF_X22_Y10_N29
anterior2 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \anterior2~0_combout\,
	clrn => \reset~input_o\,
	ena => \Equal0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \anterior2~q\);

-- Location: LCCOMB_X22_Y10_N30
\B[0]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \B[0]~4_combout\ = B(0) $ (((!\key2~input_o\ & (!\anterior2~q\ & \Equal0~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key2~input_o\,
	datab => \anterior2~q\,
	datac => B(0),
	datad => \Equal0~6_combout\,
	combout => \B[0]~4_combout\);

-- Location: FF_X22_Y10_N31
\B[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \B[0]~4_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => B(0));

-- Location: LCCOMB_X22_Y10_N2
\B[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \B[1]~0_combout\ = (!\key2~input_o\ & (!\anterior2~q\ & (B(0) & \Equal0~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key2~input_o\,
	datab => \anterior2~q\,
	datac => B(0),
	datad => \Equal0~6_combout\,
	combout => \B[1]~0_combout\);

-- Location: LCCOMB_X23_Y10_N6
\B[1]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \B[1]~3_combout\ = B(1) $ (\B[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => B(1),
	datad => \B[1]~0_combout\,
	combout => \B[1]~3_combout\);

-- Location: FF_X23_Y10_N7
\B[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \B[1]~3_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => B(1));

-- Location: LCCOMB_X23_Y10_N2
\B[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \B[2]~2_combout\ = B(2) $ (((B(1) & \B[1]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(1),
	datac => B(2),
	datad => \B[1]~0_combout\,
	combout => \B[2]~2_combout\);

-- Location: FF_X23_Y10_N3
\B[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \B[2]~2_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => B(2));

-- Location: LCCOMB_X22_Y10_N4
\B[3]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \B[3]~1_combout\ = B(3) $ (((B(1) & (B(2) & \B[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(1),
	datab => B(2),
	datac => B(3),
	datad => \B[1]~0_combout\,
	combout => \B[3]~1_combout\);

-- Location: FF_X22_Y10_N5
\B[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \B[3]~1_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => B(3));

-- Location: IOIBUF_X34_Y12_N15
\key1~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key1,
	o => \key1~input_o\);

-- Location: LCCOMB_X22_Y10_N24
\anterior1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \anterior1~0_combout\ = !\key1~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key1~input_o\,
	combout => \anterior1~0_combout\);

-- Location: FF_X22_Y10_N25
anterior1 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \anterior1~0_combout\,
	clrn => \reset~input_o\,
	ena => \Equal0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \anterior1~q\);

-- Location: LCCOMB_X23_Y10_N22
\A[0]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \A[0]~4_combout\ = A(0) $ (((!\key1~input_o\ & (!\anterior1~q\ & \Equal0~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \key1~input_o\,
	datab => \anterior1~q\,
	datac => A(0),
	datad => \Equal0~6_combout\,
	combout => \A[0]~4_combout\);

-- Location: FF_X23_Y10_N23
\A[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \A[0]~4_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => A(0));

-- Location: LCCOMB_X23_Y10_N18
\A[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \A[1]~0_combout\ = (A(0) & (!\key1~input_o\ & (!\anterior1~q\ & \Equal0~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(0),
	datab => \key1~input_o\,
	datac => \anterior1~q\,
	datad => \Equal0~6_combout\,
	combout => \A[1]~0_combout\);

-- Location: LCCOMB_X23_Y10_N20
\A[1]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \A[1]~3_combout\ = A(1) $ (\A[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => A(1),
	datad => \A[1]~0_combout\,
	combout => \A[1]~3_combout\);

-- Location: FF_X23_Y10_N21
\A[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \A[1]~3_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => A(1));

-- Location: LCCOMB_X23_Y10_N16
\A[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \A[2]~2_combout\ = A(2) $ (((A(1) & \A[1]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => A(1),
	datac => A(2),
	datad => \A[1]~0_combout\,
	combout => \A[2]~2_combout\);

-- Location: FF_X23_Y10_N17
\A[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \A[2]~2_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => A(2));

-- Location: LCCOMB_X23_Y10_N4
\A[3]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \A[3]~1_combout\ = A(3) $ (((A(2) & (A(1) & \A[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(2),
	datab => A(1),
	datac => A(3),
	datad => \A[1]~0_combout\,
	combout => \A[3]~1_combout\);

-- Location: FF_X23_Y10_N5
\A[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \A[3]~1_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => A(3));

-- Location: LCCOMB_X24_Y11_N14
\unidade|Add1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Add1~0_combout\ = (B(0) & (A(0) $ (VCC))) # (!B(0) & ((A(0)) # (GND)))
-- \unidade|Add1~1\ = CARRY((A(0)) # (!B(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(0),
	datab => A(0),
	datad => VCC,
	combout => \unidade|Add1~0_combout\,
	cout => \unidade|Add1~1\);

-- Location: LCCOMB_X24_Y11_N16
\unidade|Add1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Add1~2_combout\ = (A(1) & ((B(1) & (!\unidade|Add1~1\)) # (!B(1) & (\unidade|Add1~1\ & VCC)))) # (!A(1) & ((B(1) & ((\unidade|Add1~1\) # (GND))) # (!B(1) & (!\unidade|Add1~1\))))
-- \unidade|Add1~3\ = CARRY((A(1) & (B(1) & !\unidade|Add1~1\)) # (!A(1) & ((B(1)) # (!\unidade|Add1~1\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => A(1),
	datab => B(1),
	datad => VCC,
	cin => \unidade|Add1~1\,
	combout => \unidade|Add1~2_combout\,
	cout => \unidade|Add1~3\);

-- Location: LCCOMB_X24_Y11_N18
\unidade|Add1~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Add1~4_combout\ = ((A(2) $ (B(2) $ (\unidade|Add1~3\)))) # (GND)
-- \unidade|Add1~5\ = CARRY((A(2) & ((!\unidade|Add1~3\) # (!B(2)))) # (!A(2) & (!B(2) & !\unidade|Add1~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => A(2),
	datab => B(2),
	datad => VCC,
	cin => \unidade|Add1~3\,
	combout => \unidade|Add1~4_combout\,
	cout => \unidade|Add1~5\);

-- Location: LCCOMB_X24_Y11_N20
\unidade|Add1~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Add1~6_combout\ = (B(3) & ((A(3) & (!\unidade|Add1~5\)) # (!A(3) & ((\unidade|Add1~5\) # (GND))))) # (!B(3) & ((A(3) & (\unidade|Add1~5\ & VCC)) # (!A(3) & (!\unidade|Add1~5\))))
-- \unidade|Add1~7\ = CARRY((B(3) & ((!\unidade|Add1~5\) # (!A(3)))) # (!B(3) & (!A(3) & !\unidade|Add1~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => B(3),
	datab => A(3),
	datad => VCC,
	cin => \unidade|Add1~5\,
	combout => \unidade|Add1~6_combout\,
	cout => \unidade|Add1~7\);

-- Location: LCCOMB_X24_Y11_N22
\unidade|Add1~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Add1~8_combout\ = !\unidade|Add1~7\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \unidade|Add1~7\,
	combout => \unidade|Add1~8_combout\);

-- Location: IOIBUF_X34_Y12_N8
\key3~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_key3,
	o => \key3~input_o\);

-- Location: LCCOMB_X23_Y10_N8
\anterior3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \anterior3~0_combout\ = !\key3~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \key3~input_o\,
	combout => \anterior3~0_combout\);

-- Location: FF_X23_Y10_N9
anterior3 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \anterior3~0_combout\,
	clrn => \reset~input_o\,
	ena => \Equal0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \anterior3~q\);

-- Location: LCCOMB_X23_Y10_N26
\SS[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \SS[1]~0_combout\ = (!\anterior3~q\ & !\key3~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \anterior3~q\,
	datad => \key3~input_o\,
	combout => \SS[1]~0_combout\);

-- Location: LCCOMB_X23_Y10_N12
\SS[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \SS[0]~1_combout\ = SS(0) $ (((\SS[1]~0_combout\ & (\Equal0~0_combout\ & \Equal0~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SS[1]~0_combout\,
	datab => \Equal0~0_combout\,
	datac => SS(0),
	datad => \Equal0~5_combout\,
	combout => \SS[0]~1_combout\);

-- Location: FF_X23_Y10_N13
\SS[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \SS[0]~1_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SS(0));

-- Location: LCCOMB_X23_Y10_N14
\SS[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \SS[1]~2_combout\ = SS(1) $ (((\SS[1]~0_combout\ & (SS(0) & \Equal0~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SS[1]~0_combout\,
	datab => SS(0),
	datac => SS(1),
	datad => \Equal0~6_combout\,
	combout => \SS[1]~2_combout\);

-- Location: FF_X23_Y10_N15
\SS[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \SS[1]~2_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => SS(1));

-- Location: LCCOMB_X24_Y10_N6
\unidade|soma_5b[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|soma_5b[0]~0_combout\ = (B(0) & (A(0) $ (VCC))) # (!B(0) & (A(0) & VCC))
-- \unidade|soma_5b[0]~1\ = CARRY((B(0) & A(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(0),
	datab => A(0),
	datad => VCC,
	combout => \unidade|soma_5b[0]~0_combout\,
	cout => \unidade|soma_5b[0]~1\);

-- Location: LCCOMB_X24_Y10_N8
\unidade|soma_5b[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|soma_5b[1]~2_combout\ = (B(1) & ((A(1) & (\unidade|soma_5b[0]~1\ & VCC)) # (!A(1) & (!\unidade|soma_5b[0]~1\)))) # (!B(1) & ((A(1) & (!\unidade|soma_5b[0]~1\)) # (!A(1) & ((\unidade|soma_5b[0]~1\) # (GND)))))
-- \unidade|soma_5b[1]~3\ = CARRY((B(1) & (!A(1) & !\unidade|soma_5b[0]~1\)) # (!B(1) & ((!\unidade|soma_5b[0]~1\) # (!A(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => B(1),
	datab => A(1),
	datad => VCC,
	cin => \unidade|soma_5b[0]~1\,
	combout => \unidade|soma_5b[1]~2_combout\,
	cout => \unidade|soma_5b[1]~3\);

-- Location: LCCOMB_X24_Y10_N10
\unidade|soma_5b[2]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|soma_5b[2]~4_combout\ = ((B(2) $ (A(2) $ (!\unidade|soma_5b[1]~3\)))) # (GND)
-- \unidade|soma_5b[2]~5\ = CARRY((B(2) & ((A(2)) # (!\unidade|soma_5b[1]~3\))) # (!B(2) & (A(2) & !\unidade|soma_5b[1]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => B(2),
	datab => A(2),
	datad => VCC,
	cin => \unidade|soma_5b[1]~3\,
	combout => \unidade|soma_5b[2]~4_combout\,
	cout => \unidade|soma_5b[2]~5\);

-- Location: LCCOMB_X24_Y10_N12
\unidade|soma_5b[3]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|soma_5b[3]~6_combout\ = (B(3) & ((A(3) & (\unidade|soma_5b[2]~5\ & VCC)) # (!A(3) & (!\unidade|soma_5b[2]~5\)))) # (!B(3) & ((A(3) & (!\unidade|soma_5b[2]~5\)) # (!A(3) & ((\unidade|soma_5b[2]~5\) # (GND)))))
-- \unidade|soma_5b[3]~7\ = CARRY((B(3) & (!A(3) & !\unidade|soma_5b[2]~5\)) # (!B(3) & ((!\unidade|soma_5b[2]~5\) # (!A(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => B(3),
	datab => A(3),
	datad => VCC,
	cin => \unidade|soma_5b[2]~5\,
	combout => \unidade|soma_5b[3]~6_combout\,
	cout => \unidade|soma_5b[3]~7\);

-- Location: LCCOMB_X24_Y10_N14
\unidade|Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Add0~0_combout\ = !\unidade|soma_5b[3]~7\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \unidade|soma_5b[3]~7\,
	combout => \unidade|Add0~0_combout\);

-- Location: LCCOMB_X24_Y10_N20
\unidade|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux4~0_combout\ = (!SS(1) & ((SS(0) & (\unidade|Add1~8_combout\)) # (!SS(0) & ((\unidade|Add0~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Add1~8_combout\,
	datab => SS(1),
	datac => \unidade|Add0~0_combout\,
	datad => SS(0),
	combout => \unidade|Mux4~0_combout\);

-- Location: LCCOMB_X24_Y10_N0
\unidade|Mux5~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux5~1_combout\ = (SS(0) & ((\unidade|Add1~6_combout\ & ((A(3)) # (!B(3)))) # (!\unidade|Add1~6_combout\ & ((B(3)) # (!A(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Add1~6_combout\,
	datab => A(3),
	datac => B(3),
	datad => SS(0),
	combout => \unidade|Mux5~1_combout\);

-- Location: LCCOMB_X24_Y10_N18
\unidade|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux5~0_combout\ = (!SS(0) & ((\unidade|soma_5b[3]~6_combout\ & ((A(3)) # (B(3)))) # (!\unidade|soma_5b[3]~6_combout\ & ((!B(3)) # (!A(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|soma_5b[3]~6_combout\,
	datab => A(3),
	datac => B(3),
	datad => SS(0),
	combout => \unidade|Mux5~0_combout\);

-- Location: LCCOMB_X24_Y10_N16
\unidade|Mux5~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux5~2_combout\ = (\unidade|Mux5~1_combout\) # ((SS(1)) # (\unidade|Mux5~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \unidade|Mux5~1_combout\,
	datac => SS(1),
	datad => \unidade|Mux5~0_combout\,
	combout => \unidade|Mux5~2_combout\);

-- Location: LCCOMB_X24_Y9_N26
\Mux34~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux34~0_combout\ = (B(2) & (!B(1) & (B(0) $ (!B(3))))) # (!B(2) & (B(0) & (B(3) $ (!B(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(2),
	datab => B(0),
	datac => B(3),
	datad => B(1),
	combout => \Mux34~0_combout\);

-- Location: LCCOMB_X24_Y9_N0
\Mux13~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux13~0_combout\ = (B(3) & (B(2) & (B(0) $ (!B(1))))) # (!B(3) & (!B(1) & (B(2) $ (B(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(2),
	datab => B(0),
	datac => B(3),
	datad => B(1),
	combout => \Mux13~0_combout\);

-- Location: LCCOMB_X24_Y10_N24
\unidade|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux2~0_combout\ = (B(1) & ((SS(0)) # ((SS(1) & A(1))))) # (!B(1) & (SS(0) & ((A(1)) # (!SS(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(1),
	datab => SS(0),
	datac => SS(1),
	datad => A(1),
	combout => \unidade|Mux2~0_combout\);

-- Location: LCCOMB_X24_Y10_N30
\unidade|Mux2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux2~1_combout\ = (SS(1) & (((\unidade|Mux2~0_combout\)))) # (!SS(1) & ((\unidade|Mux2~0_combout\ & (\unidade|Add1~2_combout\)) # (!\unidade|Mux2~0_combout\ & ((\unidade|soma_5b[1]~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Add1~2_combout\,
	datab => SS(1),
	datac => \unidade|soma_5b[1]~2_combout\,
	datad => \unidade|Mux2~0_combout\,
	combout => \unidade|Mux2~1_combout\);

-- Location: LCCOMB_X23_Y10_N30
\unidade|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux0~0_combout\ = (A(3) & ((SS(0)) # ((B(3) & SS(1))))) # (!A(3) & (SS(0) & ((B(3)) # (!SS(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(3),
	datab => B(3),
	datac => SS(1),
	datad => SS(0),
	combout => \unidade|Mux0~0_combout\);

-- Location: LCCOMB_X24_Y10_N4
\unidade|Mux0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux0~1_combout\ = (SS(1) & (((!\unidade|Mux0~0_combout\)))) # (!SS(1) & ((\unidade|Mux0~0_combout\ & ((!\unidade|Add1~6_combout\))) # (!\unidade|Mux0~0_combout\ & (!\unidade|soma_5b[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001111011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|soma_5b[3]~6_combout\,
	datab => SS(1),
	datac => \unidade|Add1~6_combout\,
	datad => \unidade|Mux0~0_combout\,
	combout => \unidade|Mux0~1_combout\);

-- Location: LCCOMB_X24_Y9_N22
\unidade|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux1~0_combout\ = (SS(1) & ((SS(0) & ((B(2)) # (A(2)))) # (!SS(0) & (B(2) & A(2))))) # (!SS(1) & (SS(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => SS(1),
	datab => SS(0),
	datac => B(2),
	datad => A(2),
	combout => \unidade|Mux1~0_combout\);

-- Location: LCCOMB_X24_Y9_N12
\unidade|Mux1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux1~1_combout\ = (\unidade|Mux1~0_combout\ & (((SS(1)) # (\unidade|Add1~4_combout\)))) # (!\unidade|Mux1~0_combout\ & (\unidade|soma_5b[2]~4_combout\ & (!SS(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux1~0_combout\,
	datab => \unidade|soma_5b[2]~4_combout\,
	datac => SS(1),
	datad => \unidade|Add1~4_combout\,
	combout => \unidade|Mux1~1_combout\);

-- Location: LCCOMB_X24_Y10_N28
\unidade|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux3~0_combout\ = (B(0) & ((SS(0)) # ((A(0) & SS(1))))) # (!B(0) & (SS(0) & ((A(0)) # (!SS(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(0),
	datab => A(0),
	datac => SS(1),
	datad => SS(0),
	combout => \unidade|Mux3~0_combout\);

-- Location: LCCOMB_X24_Y10_N26
\unidade|Mux3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \unidade|Mux3~1_combout\ = (\unidade|Mux3~0_combout\ & (((SS(1)) # (\unidade|Add1~0_combout\)))) # (!\unidade|Mux3~0_combout\ & (\unidade|soma_5b[0]~0_combout\ & (!SS(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|soma_5b[0]~0_combout\,
	datab => \unidade|Mux3~0_combout\,
	datac => SS(1),
	datad => \unidade|Add1~0_combout\,
	combout => \unidade|Mux3~1_combout\);

-- Location: LCCOMB_X23_Y9_N12
\Mux41~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux41~0_combout\ = (\unidade|Mux0~1_combout\ & (!\unidade|Mux2~1_combout\ & (\unidade|Mux1~1_combout\ $ (\unidade|Mux3~1_combout\)))) # (!\unidade|Mux0~1_combout\ & (\unidade|Mux3~1_combout\ & (\unidade|Mux2~1_combout\ $ (\unidade|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \unidade|Mux0~1_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux41~0_combout\);

-- Location: LCCOMB_X23_Y9_N18
\Mux20~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux20~0_combout\ = (\unidade|Mux0~1_combout\ & (!\unidade|Mux2~1_combout\ & (\unidade|Mux1~1_combout\ $ (\unidade|Mux3~1_combout\)))) # (!\unidade|Mux0~1_combout\ & (\unidade|Mux1~1_combout\ & (\unidade|Mux2~1_combout\ $ (!\unidade|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \unidade|Mux0~1_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux20~0_combout\);

-- Location: LCCOMB_X23_Y11_N30
\indice[0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \indice[0]~2_combout\ = !indice(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => indice(0),
	combout => \indice[0]~2_combout\);

-- Location: LCCOMB_X22_Y11_N0
\Add8~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~1_cout\ = CARRY((contador(1) & contador(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador(1),
	datab => contador(0),
	datad => VCC,
	cout => \Add8~1_cout\);

-- Location: LCCOMB_X22_Y11_N2
\Add8~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~2_combout\ = (contador_scan(2) & (!\Add8~1_cout\)) # (!contador_scan(2) & ((\Add8~1_cout\) # (GND)))
-- \Add8~3\ = CARRY((!\Add8~1_cout\) # (!contador_scan(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador_scan(2),
	datad => VCC,
	cin => \Add8~1_cout\,
	combout => \Add8~2_combout\,
	cout => \Add8~3\);

-- Location: FF_X22_Y11_N3
\contador_scan[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add8~2_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(2));

-- Location: LCCOMB_X22_Y11_N4
\Add8~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~4_combout\ = (contador_scan(3) & (\Add8~3\ $ (GND))) # (!contador_scan(3) & (!\Add8~3\ & VCC))
-- \Add8~5\ = CARRY((contador_scan(3) & !\Add8~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador_scan(3),
	datad => VCC,
	cin => \Add8~3\,
	combout => \Add8~4_combout\,
	cout => \Add8~5\);

-- Location: FF_X22_Y11_N5
\contador_scan[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add8~4_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(3));

-- Location: LCCOMB_X22_Y11_N6
\Add8~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~6_combout\ = (contador_scan(4) & (!\Add8~5\)) # (!contador_scan(4) & ((\Add8~5\) # (GND)))
-- \Add8~7\ = CARRY((!\Add8~5\) # (!contador_scan(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador_scan(4),
	datad => VCC,
	cin => \Add8~5\,
	combout => \Add8~6_combout\,
	cout => \Add8~7\);

-- Location: LCCOMB_X22_Y11_N30
\contador_scan~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador_scan~5_combout\ = (\Add8~6_combout\ & !\Equal1~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add8~6_combout\,
	datad => \Equal1~4_combout\,
	combout => \contador_scan~5_combout\);

-- Location: FF_X22_Y11_N31
\contador_scan[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador_scan~5_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(4));

-- Location: LCCOMB_X22_Y11_N8
\Add8~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~8_combout\ = (contador_scan(5) & (\Add8~7\ $ (GND))) # (!contador_scan(5) & (!\Add8~7\ & VCC))
-- \Add8~9\ = CARRY((contador_scan(5) & !\Add8~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador_scan(5),
	datad => VCC,
	cin => \Add8~7\,
	combout => \Add8~8_combout\,
	cout => \Add8~9\);

-- Location: FF_X22_Y11_N9
\contador_scan[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add8~8_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(5));

-- Location: LCCOMB_X22_Y11_N10
\Add8~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~10_combout\ = (contador_scan(6) & (!\Add8~9\)) # (!contador_scan(6) & ((\Add8~9\) # (GND)))
-- \Add8~11\ = CARRY((!\Add8~9\) # (!contador_scan(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador_scan(6),
	datad => VCC,
	cin => \Add8~9\,
	combout => \Add8~10_combout\,
	cout => \Add8~11\);

-- Location: LCCOMB_X21_Y11_N6
\contador_scan~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador_scan~4_combout\ = (\Add8~10_combout\ & !\Equal1~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add8~10_combout\,
	datac => \Equal1~4_combout\,
	combout => \contador_scan~4_combout\);

-- Location: FF_X21_Y11_N7
\contador_scan[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador_scan~4_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(6));

-- Location: LCCOMB_X22_Y11_N12
\Add8~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~12_combout\ = (contador_scan(7) & (\Add8~11\ $ (GND))) # (!contador_scan(7) & (!\Add8~11\ & VCC))
-- \Add8~13\ = CARRY((contador_scan(7) & !\Add8~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador_scan(7),
	datad => VCC,
	cin => \Add8~11\,
	combout => \Add8~12_combout\,
	cout => \Add8~13\);

-- Location: FF_X22_Y11_N13
\contador_scan[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add8~12_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(7));

-- Location: LCCOMB_X22_Y11_N14
\Add8~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~14_combout\ = (contador_scan(8) & (!\Add8~13\)) # (!contador_scan(8) & ((\Add8~13\) # (GND)))
-- \Add8~15\ = CARRY((!\Add8~13\) # (!contador_scan(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador_scan(8),
	datad => VCC,
	cin => \Add8~13\,
	combout => \Add8~14_combout\,
	cout => \Add8~15\);

-- Location: LCCOMB_X22_Y10_N0
\contador_scan~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador_scan~3_combout\ = (!\Equal1~4_combout\ & \Add8~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal1~4_combout\,
	datad => \Add8~14_combout\,
	combout => \contador_scan~3_combout\);

-- Location: FF_X22_Y10_N1
\contador_scan[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador_scan~3_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(8));

-- Location: LCCOMB_X22_Y11_N16
\Add8~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~16_combout\ = (contador_scan(9) & (\Add8~15\ $ (GND))) # (!contador_scan(9) & (!\Add8~15\ & VCC))
-- \Add8~17\ = CARRY((contador_scan(9) & !\Add8~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador_scan(9),
	datad => VCC,
	cin => \Add8~15\,
	combout => \Add8~16_combout\,
	cout => \Add8~17\);

-- Location: LCCOMB_X22_Y10_N22
\contador_scan~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador_scan~2_combout\ = (!\Equal1~4_combout\ & \Add8~16_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal1~4_combout\,
	datad => \Add8~16_combout\,
	combout => \contador_scan~2_combout\);

-- Location: FF_X22_Y10_N23
\contador_scan[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador_scan~2_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(9));

-- Location: LCCOMB_X22_Y11_N18
\Add8~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~18_combout\ = (contador_scan(10) & (!\Add8~17\)) # (!contador_scan(10) & ((\Add8~17\) # (GND)))
-- \Add8~19\ = CARRY((!\Add8~17\) # (!contador_scan(10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador_scan(10),
	datad => VCC,
	cin => \Add8~17\,
	combout => \Add8~18_combout\,
	cout => \Add8~19\);

-- Location: FF_X22_Y11_N19
\contador_scan[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add8~18_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(10));

-- Location: LCCOMB_X22_Y11_N20
\Add8~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~20_combout\ = (contador_scan(11) & (\Add8~19\ $ (GND))) # (!contador_scan(11) & (!\Add8~19\ & VCC))
-- \Add8~21\ = CARRY((contador_scan(11) & !\Add8~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador_scan(11),
	datad => VCC,
	cin => \Add8~19\,
	combout => \Add8~20_combout\,
	cout => \Add8~21\);

-- Location: FF_X22_Y11_N21
\contador_scan[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add8~20_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(11));

-- Location: LCCOMB_X22_Y11_N22
\Add8~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~22_combout\ = (contador_scan(12) & (!\Add8~21\)) # (!contador_scan(12) & ((\Add8~21\) # (GND)))
-- \Add8~23\ = CARRY((!\Add8~21\) # (!contador_scan(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => contador_scan(12),
	datad => VCC,
	cin => \Add8~21\,
	combout => \Add8~22_combout\,
	cout => \Add8~23\);

-- Location: FF_X22_Y11_N23
\contador_scan[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add8~22_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(12));

-- Location: LCCOMB_X22_Y11_N24
\Add8~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~24_combout\ = (contador_scan(13) & (\Add8~23\ $ (GND))) # (!contador_scan(13) & (!\Add8~23\ & VCC))
-- \Add8~25\ = CARRY((contador_scan(13) & !\Add8~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador_scan(13),
	datad => VCC,
	cin => \Add8~23\,
	combout => \Add8~24_combout\,
	cout => \Add8~25\);

-- Location: FF_X22_Y11_N25
\contador_scan[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add8~24_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(13));

-- Location: LCCOMB_X22_Y11_N26
\Add8~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~26_combout\ = (contador_scan(14) & (!\Add8~25\)) # (!contador_scan(14) & ((\Add8~25\) # (GND)))
-- \Add8~27\ = CARRY((!\Add8~25\) # (!contador_scan(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => contador_scan(14),
	datad => VCC,
	cin => \Add8~25\,
	combout => \Add8~26_combout\,
	cout => \Add8~27\);

-- Location: LCCOMB_X23_Y11_N28
\contador_scan~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador_scan~1_combout\ = (\Add8~26_combout\ & !\Equal1~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add8~26_combout\,
	datad => \Equal1~4_combout\,
	combout => \contador_scan~1_combout\);

-- Location: FF_X23_Y11_N29
\contador_scan[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador_scan~1_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(14));

-- Location: LCCOMB_X22_Y11_N28
\Add8~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add8~28_combout\ = \Add8~27\ $ (!contador_scan(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => contador_scan(15),
	cin => \Add8~27\,
	combout => \Add8~28_combout\);

-- Location: LCCOMB_X21_Y11_N8
\contador_scan~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \contador_scan~0_combout\ = (!\Equal1~4_combout\ & \Add8~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Equal1~4_combout\,
	datad => \Add8~28_combout\,
	combout => \contador_scan~0_combout\);

-- Location: FF_X21_Y11_N9
\contador_scan[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \contador_scan~0_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_scan(15));

-- Location: LCCOMB_X22_Y10_N6
\Equal1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = (contador_scan(15) & (contador_scan(14) & (contador(1) & contador(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador_scan(15),
	datab => contador_scan(14),
	datac => contador(1),
	datad => contador(0),
	combout => \Equal1~0_combout\);

-- Location: LCCOMB_X22_Y10_N16
\Equal1~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~3_combout\ = (!contador_scan(5) & (contador_scan(2) & (!contador_scan(4) & contador_scan(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador_scan(5),
	datab => contador_scan(2),
	datac => contador_scan(4),
	datad => contador_scan(3),
	combout => \Equal1~3_combout\);

-- Location: LCCOMB_X22_Y10_N8
\Equal1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = (!contador_scan(11) & (!contador_scan(13) & (!contador_scan(10) & !contador_scan(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador_scan(11),
	datab => contador_scan(13),
	datac => contador_scan(10),
	datad => contador_scan(12),
	combout => \Equal1~1_combout\);

-- Location: LCCOMB_X22_Y10_N10
\Equal1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~2_combout\ = (contador_scan(9) & (contador_scan(8) & (!contador_scan(7) & contador_scan(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => contador_scan(9),
	datab => contador_scan(8),
	datac => contador_scan(7),
	datad => contador_scan(6),
	combout => \Equal1~2_combout\);

-- Location: LCCOMB_X22_Y10_N14
\Equal1~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~4_combout\ = (\Equal1~0_combout\ & (\Equal1~3_combout\ & (\Equal1~1_combout\ & \Equal1~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~0_combout\,
	datab => \Equal1~3_combout\,
	datac => \Equal1~1_combout\,
	datad => \Equal1~2_combout\,
	combout => \Equal1~4_combout\);

-- Location: FF_X23_Y11_N31
\indice[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \indice[0]~2_combout\,
	clrn => \reset~input_o\,
	ena => \Equal1~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => indice(0));

-- Location: LCCOMB_X23_Y11_N20
\indice~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \indice~0_combout\ = (indice(0) & (!indice(2) & indice(1))) # (!indice(0) & (indice(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => indice(0),
	datac => indice(2),
	datad => indice(1),
	combout => \indice~0_combout\);

-- Location: FF_X23_Y11_N21
\indice[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \indice~0_combout\,
	clrn => \reset~input_o\,
	ena => \Equal1~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => indice(2));

-- Location: LCCOMB_X24_Y10_N2
\indice~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \indice~1_combout\ = (indice(0) & (!indice(1) & !indice(2))) # (!indice(0) & (indice(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => indice(0),
	datac => indice(1),
	datad => indice(2),
	combout => \indice~1_combout\);

-- Location: FF_X24_Y10_N3
\indice[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \indice~1_combout\,
	clrn => \reset~input_o\,
	ena => \Equal1~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => indice(1));

-- Location: LCCOMB_X23_Y9_N0
\Mux48~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux48~1_combout\ = (SS(1) & ((\Mux41~0_combout\) # ((indice(1))))) # (!SS(1) & (((\Mux20~0_combout\ & !indice(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux41~0_combout\,
	datab => \Mux20~0_combout\,
	datac => SS(1),
	datad => indice(1),
	combout => \Mux48~1_combout\);

-- Location: LCCOMB_X24_Y9_N20
\Mux48~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux48~2_combout\ = (\Mux48~1_combout\ & ((\Mux34~0_combout\) # ((!indice(1))))) # (!\Mux48~1_combout\ & (((\Mux13~0_combout\ & indice(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux34~0_combout\,
	datab => \Mux13~0_combout\,
	datac => \Mux48~1_combout\,
	datad => indice(1),
	combout => \Mux48~2_combout\);

-- Location: LCCOMB_X22_Y9_N0
\Mux27~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux27~0_combout\ = (A(3) & (A(0) & (A(2) $ (A(1))))) # (!A(3) & (!A(1) & (A(0) $ (A(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(0),
	datab => A(3),
	datac => A(2),
	datad => A(1),
	combout => \Mux27~0_combout\);

-- Location: LCCOMB_X23_Y10_N24
\Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux6~0_combout\ = (A(3) & (A(2) & (A(0) $ (!A(1))))) # (!A(3) & (!A(1) & (A(2) $ (A(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(3),
	datab => A(2),
	datac => A(0),
	datad => A(1),
	combout => \Mux6~0_combout\);

-- Location: LCCOMB_X23_Y8_N4
\Mux48~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux48~0_combout\ = (indice(2) & ((SS(1) & (\Mux27~0_combout\)) # (!SS(1) & ((\Mux6~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => SS(1),
	datab => \Mux27~0_combout\,
	datac => \Mux6~0_combout\,
	datad => indice(2),
	combout => \Mux48~0_combout\);

-- Location: LCCOMB_X24_Y8_N24
\Mux48~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux48~3_combout\ = (indice(0)) # ((\Mux48~0_combout\) # ((\Mux48~2_combout\ & !indice(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux48~2_combout\,
	datab => indice(0),
	datac => \Mux48~0_combout\,
	datad => indice(2),
	combout => \Mux48~3_combout\);

-- Location: LCCOMB_X24_Y9_N14
\Mux26~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux26~0_combout\ = (A(3) & ((A(0) & ((A(1)))) # (!A(0) & (A(2))))) # (!A(3) & (A(2) & (A(0) $ (A(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(2),
	datab => A(3),
	datac => A(0),
	datad => A(1),
	combout => \Mux26~0_combout\);

-- Location: LCCOMB_X21_Y9_N24
\Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux5~0_combout\ = (A(3) & (!A(2) & ((A(1))))) # (!A(3) & (A(2) & (A(0) $ (A(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010011001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(3),
	datab => A(2),
	datac => A(0),
	datad => A(1),
	combout => \Mux5~0_combout\);

-- Location: LCCOMB_X24_Y9_N28
\Mux47~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux47~0_combout\ = (indice(2) & ((SS(1) & (\Mux26~0_combout\)) # (!SS(1) & ((\Mux5~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => SS(1),
	datab => \Mux26~0_combout\,
	datac => \Mux5~0_combout\,
	datad => indice(2),
	combout => \Mux47~0_combout\);

-- Location: LCCOMB_X23_Y9_N22
\Mux40~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux40~0_combout\ = (\unidade|Mux2~1_combout\ & ((\unidade|Mux3~1_combout\ & (!\unidade|Mux0~1_combout\)) # (!\unidade|Mux3~1_combout\ & ((\unidade|Mux1~1_combout\))))) # (!\unidade|Mux2~1_combout\ & (\unidade|Mux1~1_combout\ & (\unidade|Mux0~1_combout\ $ 
-- (!\unidade|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \unidade|Mux0~1_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux40~0_combout\);

-- Location: LCCOMB_X23_Y9_N28
\Mux19~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux19~0_combout\ = (\unidade|Mux0~1_combout\ & (\unidade|Mux1~1_combout\ & (\unidade|Mux2~1_combout\ $ (\unidade|Mux3~1_combout\)))) # (!\unidade|Mux0~1_combout\ & (\unidade|Mux2~1_combout\ & (!\unidade|Mux1~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100001010000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \unidade|Mux0~1_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux19~0_combout\);

-- Location: LCCOMB_X23_Y9_N14
\Mux47~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux47~1_combout\ = (SS(1) & ((\Mux40~0_combout\) # ((indice(1))))) # (!SS(1) & (((\Mux19~0_combout\ & !indice(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux40~0_combout\,
	datab => \Mux19~0_combout\,
	datac => SS(1),
	datad => indice(1),
	combout => \Mux47~1_combout\);

-- Location: LCCOMB_X24_Y9_N2
\Mux12~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux12~0_combout\ = (B(2) & (!B(3) & (B(0) $ (B(1))))) # (!B(2) & (((B(3) & B(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101001000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(2),
	datab => B(0),
	datac => B(3),
	datad => B(1),
	combout => \Mux12~0_combout\);

-- Location: LCCOMB_X24_Y9_N8
\Mux33~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux33~0_combout\ = (B(3) & ((B(0) & ((B(1)))) # (!B(0) & (B(2))))) # (!B(3) & (B(2) & (B(0) $ (B(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(2),
	datab => B(0),
	datac => B(3),
	datad => B(1),
	combout => \Mux33~0_combout\);

-- Location: LCCOMB_X24_Y9_N30
\Mux47~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux47~2_combout\ = (\Mux47~1_combout\ & (((\Mux33~0_combout\) # (!indice(1))))) # (!\Mux47~1_combout\ & (\Mux12~0_combout\ & ((indice(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux47~1_combout\,
	datab => \Mux12~0_combout\,
	datac => \Mux33~0_combout\,
	datad => indice(1),
	combout => \Mux47~2_combout\);

-- Location: LCCOMB_X24_Y8_N30
\Mux47~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux47~3_combout\ = (\Mux47~0_combout\) # ((indice(0)) # ((\Mux47~2_combout\ & !indice(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux47~0_combout\,
	datab => indice(0),
	datac => \Mux47~2_combout\,
	datad => indice(2),
	combout => \Mux47~3_combout\);

-- Location: LCCOMB_X22_Y9_N2
\Mux46~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux46~0_combout\ = (A(0) & (A(2) & (SS(1) & A(1)))) # (!A(0) & ((A(1)) # ((A(2) & SS(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(2),
	datab => SS(1),
	datac => A(0),
	datad => A(1),
	combout => \Mux46~0_combout\);

-- Location: LCCOMB_X22_Y9_N4
\Mux46~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux46~1_combout\ = (indice(2) & (\Mux46~0_combout\ & (A(2) $ (!A(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => indice(2),
	datab => \Mux46~0_combout\,
	datac => A(2),
	datad => A(3),
	combout => \Mux46~1_combout\);

-- Location: LCCOMB_X23_Y9_N10
\Mux18~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux18~0_combout\ = (\unidade|Mux2~1_combout\ & (!\unidade|Mux3~1_combout\ & (\unidade|Mux0~1_combout\ $ (\unidade|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \unidade|Mux0~1_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux18~0_combout\);

-- Location: LCCOMB_X23_Y9_N20
\Mux39~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux39~0_combout\ = (\unidade|Mux0~1_combout\ & (\unidade|Mux2~1_combout\ & (!\unidade|Mux1~1_combout\ & !\unidade|Mux3~1_combout\))) # (!\unidade|Mux0~1_combout\ & (\unidade|Mux1~1_combout\ & ((\unidade|Mux2~1_combout\) # (!\unidade|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \unidade|Mux0~1_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux39~0_combout\);

-- Location: LCCOMB_X23_Y9_N16
\Mux46~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux46~2_combout\ = (SS(1) & (((\Mux39~0_combout\) # (indice(1))))) # (!SS(1) & (\Mux18~0_combout\ & ((!indice(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux18~0_combout\,
	datab => \Mux39~0_combout\,
	datac => SS(1),
	datad => indice(1),
	combout => \Mux46~2_combout\);

-- Location: LCCOMB_X24_Y9_N18
\Mux32~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux32~0_combout\ = (B(2) & (B(3) & ((B(1)) # (!B(0))))) # (!B(2) & (!B(0) & (!B(3) & B(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(2),
	datab => B(0),
	datac => B(3),
	datad => B(1),
	combout => \Mux32~0_combout\);

-- Location: LCCOMB_X24_Y9_N4
\Mux11~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux11~0_combout\ = (!B(0) & (B(1) & (B(2) $ (!B(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(2),
	datab => B(0),
	datac => B(3),
	datad => B(1),
	combout => \Mux11~0_combout\);

-- Location: LCCOMB_X24_Y9_N24
\Mux46~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux46~3_combout\ = (\Mux46~2_combout\ & ((\Mux32~0_combout\) # ((!indice(1))))) # (!\Mux46~2_combout\ & (((\Mux11~0_combout\ & indice(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux46~2_combout\,
	datab => \Mux32~0_combout\,
	datac => \Mux11~0_combout\,
	datad => indice(1),
	combout => \Mux46~3_combout\);

-- Location: LCCOMB_X22_Y9_N18
\Mux46~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux46~4_combout\ = (indice(0)) # ((\Mux46~1_combout\) # ((!indice(2) & \Mux46~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => indice(2),
	datab => indice(0),
	datac => \Mux46~1_combout\,
	datad => \Mux46~3_combout\,
	combout => \Mux46~4_combout\);

-- Location: LCCOMB_X23_Y11_N12
\Mux45~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux45~0_combout\ = (SS(1) & ((indice(1) & ((B(3)))) # (!indice(1) & (!\unidade|Mux0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => SS(1),
	datab => indice(1),
	datac => \unidade|Mux0~1_combout\,
	datad => B(3),
	combout => \Mux45~0_combout\);

-- Location: LCCOMB_X23_Y11_N6
\Mux45~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux45~1_combout\ = (B(1) & ((B(0) & (B(2))) # (!B(0) & (!B(2) & \Mux45~0_combout\)))) # (!B(1) & (!\Mux45~0_combout\ & (B(0) $ (B(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(0),
	datab => B(1),
	datac => B(2),
	datad => \Mux45~0_combout\,
	combout => \Mux45~1_combout\);

-- Location: LCCOMB_X23_Y9_N30
\Mux45~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux45~2_combout\ = (\unidade|Mux2~1_combout\ & ((\unidade|Mux1~1_combout\ & ((\unidade|Mux3~1_combout\))) # (!\unidade|Mux1~1_combout\ & (\Mux45~0_combout\ & !\unidade|Mux3~1_combout\)))) # (!\unidade|Mux2~1_combout\ & (!\Mux45~0_combout\ & 
-- (\unidade|Mux1~1_combout\ $ (\unidade|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000100011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \Mux45~0_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux45~2_combout\);

-- Location: LCCOMB_X24_Y8_N12
\Mux45~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux45~3_combout\ = (indice(1) & (\Mux45~1_combout\)) # (!indice(1) & ((\Mux45~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Mux45~1_combout\,
	datac => \Mux45~2_combout\,
	datad => indice(1),
	combout => \Mux45~3_combout\);

-- Location: LCCOMB_X22_Y9_N28
\Mux45~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux45~4_combout\ = (A(3) & SS(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => A(3),
	datad => SS(1),
	combout => \Mux45~4_combout\);

-- Location: LCCOMB_X22_Y9_N30
\Mux45~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux45~5_combout\ = (A(1) & ((A(2) & ((A(0)))) # (!A(2) & (\Mux45~4_combout\ & !A(0))))) # (!A(1) & (!\Mux45~4_combout\ & (A(2) $ (A(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(2),
	datab => \Mux45~4_combout\,
	datac => A(0),
	datad => A(1),
	combout => \Mux45~5_combout\);

-- Location: LCCOMB_X24_Y8_N6
\Mux45~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux45~6_combout\ = (indice(0)) # ((indice(2) & ((\Mux45~5_combout\))) # (!indice(2) & (\Mux45~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux45~3_combout\,
	datab => indice(0),
	datac => \Mux45~5_combout\,
	datad => indice(2),
	combout => \Mux45~6_combout\);

-- Location: LCCOMB_X23_Y9_N8
\Mux44~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux44~1_combout\ = (\unidade|Mux2~1_combout\ & (!\Mux45~0_combout\ & ((\unidade|Mux3~1_combout\)))) # (!\unidade|Mux2~1_combout\ & ((\unidade|Mux1~1_combout\ & (!\Mux45~0_combout\)) # (!\unidade|Mux1~1_combout\ & ((\unidade|Mux3~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \Mux45~0_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux44~1_combout\);

-- Location: LCCOMB_X23_Y11_N4
\Mux44~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux44~0_combout\ = (B(1) & (B(0) & ((!\Mux45~0_combout\)))) # (!B(1) & ((B(2) & ((!\Mux45~0_combout\))) # (!B(2) & (B(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(0),
	datab => B(1),
	datac => B(2),
	datad => \Mux45~0_combout\,
	combout => \Mux44~0_combout\);

-- Location: LCCOMB_X23_Y11_N22
\Mux44~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux44~2_combout\ = (indice(1) & ((\Mux44~0_combout\))) # (!indice(1) & (\Mux44~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux44~1_combout\,
	datac => \Mux44~0_combout\,
	datad => indice(1),
	combout => \Mux44~2_combout\);

-- Location: LCCOMB_X23_Y10_N0
\Mux44~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux44~3_combout\ = (A(1) & (A(0) & ((!\Mux45~4_combout\)))) # (!A(1) & ((A(2) & ((!\Mux45~4_combout\))) # (!A(2) & (A(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(0),
	datab => A(2),
	datac => \Mux45~4_combout\,
	datad => A(1),
	combout => \Mux44~3_combout\);

-- Location: LCCOMB_X23_Y11_N24
\Mux44~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux44~4_combout\ = (indice(0)) # ((indice(2) & ((\Mux44~3_combout\))) # (!indice(2) & (\Mux44~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux44~2_combout\,
	datab => \Mux44~3_combout\,
	datac => indice(0),
	datad => indice(2),
	combout => \Mux44~4_combout\);

-- Location: LCCOMB_X23_Y10_N10
\Mux22~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux22~0_combout\ = (A(2) & (A(0) & (A(3) $ (A(1))))) # (!A(2) & (!A(3) & ((A(0)) # (A(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(3),
	datab => A(2),
	datac => A(0),
	datad => A(1),
	combout => \Mux22~0_combout\);

-- Location: LCCOMB_X23_Y10_N28
\Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (A(1) & ((A(3) & (A(2))) # (!A(3) & ((A(0)) # (!A(2)))))) # (!A(1) & (A(0) & ((A(3)) # (!A(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100110110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(3),
	datab => A(2),
	datac => A(0),
	datad => A(1),
	combout => \Mux1~0_combout\);

-- Location: LCCOMB_X23_Y11_N18
\Mux43~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux43~0_combout\ = (indice(2) & ((SS(1) & (\Mux22~0_combout\)) # (!SS(1) & ((\Mux1~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => SS(1),
	datab => \Mux22~0_combout\,
	datac => \Mux1~0_combout\,
	datad => indice(2),
	combout => \Mux43~0_combout\);

-- Location: LCCOMB_X23_Y11_N10
\Mux29~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux29~0_combout\ = (B(0) & (B(3) $ (((B(1)) # (!B(2)))))) # (!B(0) & (!B(2) & (B(1) & !B(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(0),
	datab => B(2),
	datac => B(1),
	datad => B(3),
	combout => \Mux29~0_combout\);

-- Location: LCCOMB_X23_Y11_N16
\Mux8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux8~0_combout\ = (B(1) & ((B(2) & ((B(0)) # (B(3)))) # (!B(2) & ((!B(3)))))) # (!B(1) & (B(0) & ((B(3)) # (!B(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(0),
	datab => B(2),
	datac => B(1),
	datad => B(3),
	combout => \Mux8~0_combout\);

-- Location: LCCOMB_X23_Y9_N26
\Mux36~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux36~0_combout\ = (\unidade|Mux2~1_combout\ & (\unidade|Mux0~1_combout\ & ((\unidade|Mux3~1_combout\) # (!\unidade|Mux1~1_combout\)))) # (!\unidade|Mux2~1_combout\ & (\unidade|Mux3~1_combout\ & (\unidade|Mux0~1_combout\ $ (\unidade|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \unidade|Mux0~1_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux36~0_combout\);

-- Location: LCCOMB_X23_Y9_N24
\Mux15~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux15~0_combout\ = (\unidade|Mux2~1_combout\ & ((\unidade|Mux0~1_combout\ & ((\unidade|Mux3~1_combout\) # (!\unidade|Mux1~1_combout\))) # (!\unidade|Mux0~1_combout\ & (\unidade|Mux1~1_combout\)))) # (!\unidade|Mux2~1_combout\ & (\unidade|Mux3~1_combout\ 
-- & ((!\unidade|Mux1~1_combout\) # (!\unidade|Mux0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110100101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \unidade|Mux0~1_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux15~0_combout\);

-- Location: LCCOMB_X23_Y9_N2
\Mux43~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux43~1_combout\ = (SS(1) & ((\Mux36~0_combout\) # ((indice(1))))) # (!SS(1) & (((\Mux15~0_combout\ & !indice(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux36~0_combout\,
	datab => \Mux15~0_combout\,
	datac => SS(1),
	datad => indice(1),
	combout => \Mux43~1_combout\);

-- Location: LCCOMB_X23_Y11_N8
\Mux43~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux43~2_combout\ = (\Mux43~1_combout\ & ((\Mux29~0_combout\) # ((!indice(1))))) # (!\Mux43~1_combout\ & (((\Mux8~0_combout\ & indice(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux29~0_combout\,
	datab => \Mux8~0_combout\,
	datac => \Mux43~1_combout\,
	datad => indice(1),
	combout => \Mux43~2_combout\);

-- Location: LCCOMB_X23_Y11_N2
\Mux43~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux43~3_combout\ = (indice(0)) # ((\Mux43~0_combout\) # ((\Mux43~2_combout\ & !indice(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => indice(0),
	datab => \Mux43~0_combout\,
	datac => \Mux43~2_combout\,
	datad => indice(2),
	combout => \Mux43~3_combout\);

-- Location: LCCOMB_X22_Y9_N8
\Mux7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux7~0_combout\ = (B(1) & (((!B(2))) # (!B(0)))) # (!B(1) & ((B(2)) # ((!B(0) & B(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011110111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(1),
	datab => B(0),
	datac => B(3),
	datad => B(2),
	combout => \Mux7~0_combout\);

-- Location: LCCOMB_X22_Y9_N26
\Mux42~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux42~0_combout\ = (indice(0) & (B(3))) # (!indice(0) & ((\Mux7~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(3),
	datac => \Mux7~0_combout\,
	datad => indice(0),
	combout => \Mux42~0_combout\);

-- Location: LCCOMB_X23_Y9_N6
\Mux35~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux35~0_combout\ = (\unidade|Mux3~1_combout\ & (\unidade|Mux0~1_combout\ & (\unidade|Mux2~1_combout\ $ (!\unidade|Mux1~1_combout\)))) # (!\unidade|Mux3~1_combout\ & (!\unidade|Mux2~1_combout\ & (\unidade|Mux0~1_combout\ $ (\unidade|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \unidade|Mux0~1_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux35~0_combout\);

-- Location: LCCOMB_X24_Y9_N10
\Mux28~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux28~0_combout\ = (B(0) & ((B(3)) # (B(2) $ (B(1))))) # (!B(0) & ((B(1)) # (B(2) $ (B(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => B(2),
	datab => B(0),
	datac => B(3),
	datad => B(1),
	combout => \Mux28~0_combout\);

-- Location: LCCOMB_X22_Y9_N14
\Mux42~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux42~2_combout\ = (SS(1) & ((indice(1) & ((!\Mux28~0_combout\))) # (!indice(1) & (\Mux35~0_combout\)))) # (!SS(1) & (((indice(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux35~0_combout\,
	datab => SS(1),
	datac => indice(1),
	datad => \Mux28~0_combout\,
	combout => \Mux42~2_combout\);

-- Location: LCCOMB_X23_Y9_N4
\Mux14~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux14~0_combout\ = (\unidade|Mux2~1_combout\ & (((!\unidade|Mux3~1_combout\) # (!\unidade|Mux1~1_combout\)))) # (!\unidade|Mux2~1_combout\ & ((\unidade|Mux1~1_combout\) # ((!\unidade|Mux0~1_combout\ & !\unidade|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \unidade|Mux2~1_combout\,
	datab => \unidade|Mux0~1_combout\,
	datac => \unidade|Mux1~1_combout\,
	datad => \unidade|Mux3~1_combout\,
	combout => \Mux14~0_combout\);

-- Location: LCCOMB_X22_Y9_N16
\Mux42~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux42~1_combout\ = (indice(0) & (((SS(1)) # (!\unidade|Mux0~1_combout\)))) # (!indice(0) & (\Mux14~0_combout\ & ((!SS(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux14~0_combout\,
	datab => indice(0),
	datac => \unidade|Mux0~1_combout\,
	datad => SS(1),
	combout => \Mux42~1_combout\);

-- Location: LCCOMB_X22_Y9_N20
\Mux42~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux42~3_combout\ = (\Mux42~2_combout\ & (((SS(1))) # (!\Mux42~0_combout\))) # (!\Mux42~2_combout\ & ((SS(1) $ (!\Mux42~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux42~0_combout\,
	datab => SS(1),
	datac => \Mux42~2_combout\,
	datad => \Mux42~1_combout\,
	combout => \Mux42~3_combout\);

-- Location: LCCOMB_X22_Y9_N6
\Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (A(0) & ((A(2) $ (A(1))))) # (!A(0) & ((A(3)) # ((A(2)) # (A(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111111110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(0),
	datab => A(3),
	datac => A(2),
	datad => A(1),
	combout => \Mux0~0_combout\);

-- Location: LCCOMB_X22_Y9_N22
\Mux21~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux21~0_combout\ = (A(0) & ((A(3)) # (A(2) $ (A(1))))) # (!A(0) & ((A(1)) # (A(3) $ (A(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => A(0),
	datab => A(3),
	datac => A(2),
	datad => A(1),
	combout => \Mux21~0_combout\);

-- Location: LCCOMB_X22_Y9_N12
\Mux42~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux42~4_combout\ = (SS(1) & (((indice(0))) # (!\Mux21~0_combout\))) # (!SS(1) & (((!A(3) & indice(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux21~0_combout\,
	datab => SS(1),
	datac => A(3),
	datad => indice(0),
	combout => \Mux42~4_combout\);

-- Location: LCCOMB_X22_Y9_N24
\Mux42~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux42~5_combout\ = (\Mux42~4_combout\) # ((!\Mux0~0_combout\ & (!indice(0) & !SS(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux0~0_combout\,
	datab => indice(0),
	datac => \Mux42~4_combout\,
	datad => SS(1),
	combout => \Mux42~5_combout\);

-- Location: LCCOMB_X22_Y9_N10
\Mux42~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Mux42~6_combout\ = (indice(2) & (((!indice(1) & \Mux42~5_combout\)))) # (!indice(2) & (\Mux42~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => indice(2),
	datab => \Mux42~3_combout\,
	datac => indice(1),
	datad => \Mux42~5_combout\,
	combout => \Mux42~6_combout\);

-- Location: LCCOMB_X24_Y8_N8
\Decoder0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Decoder0~0_combout\ = (!indice(2) & (!indice(0) & !indice(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => indice(2),
	datac => indice(0),
	datad => indice(1),
	combout => \Decoder0~0_combout\);

-- Location: LCCOMB_X24_Y8_N22
\Decoder0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Decoder0~1_combout\ = (!indice(2) & (indice(0) & !indice(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => indice(2),
	datac => indice(0),
	datad => indice(1),
	combout => \Decoder0~1_combout\);

-- Location: LCCOMB_X24_Y8_N20
\Decoder0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Decoder0~2_combout\ = (!indice(2) & (!indice(0) & indice(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => indice(2),
	datac => indice(0),
	datad => indice(1),
	combout => \Decoder0~2_combout\);

-- Location: LCCOMB_X24_Y8_N14
\Decoder0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Decoder0~3_combout\ = (!indice(2) & (indice(0) & indice(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => indice(2),
	datac => indice(0),
	datad => indice(1),
	combout => \Decoder0~3_combout\);

-- Location: LCCOMB_X24_Y8_N16
\Decoder0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Decoder0~4_combout\ = (indice(2) & (!indice(0) & !indice(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => indice(2),
	datac => indice(0),
	datad => indice(1),
	combout => \Decoder0~4_combout\);

-- Location: LCCOMB_X24_Y8_N2
\Decoder0~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Decoder0~5_combout\ = (indice(2) & (indice(0) & !indice(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => indice(2),
	datac => indice(0),
	datad => indice(1),
	combout => \Decoder0~5_combout\);

ww_led0 <= \led0~output_o\;

ww_led1 <= \led1~output_o\;

ww_led2 <= \led2~output_o\;

ww_led3 <= \led3~output_o\;

ww_dig(0) <= \dig[0]~output_o\;

ww_dig(1) <= \dig[1]~output_o\;

ww_dig(2) <= \dig[2]~output_o\;

ww_dig(3) <= \dig[3]~output_o\;

ww_dig(4) <= \dig[4]~output_o\;

ww_dig(5) <= \dig[5]~output_o\;

ww_dig(6) <= \dig[6]~output_o\;

ww_dig(7) <= \dig[7]~output_o\;

ww_sel(0) <= \sel[0]~output_o\;

ww_sel(1) <= \sel[1]~output_o\;

ww_sel(2) <= \sel[2]~output_o\;

ww_sel(3) <= \sel[3]~output_o\;

ww_sel(4) <= \sel[4]~output_o\;

ww_sel(5) <= \sel[5]~output_o\;
END structure;


