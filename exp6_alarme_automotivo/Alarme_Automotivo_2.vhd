LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY alarme_automotivo_2 Is
	PORT (
		key_porta : IN STD_LOGIC;
		key_ignicao: IN STD_LOGIC;
		key_farois: IN STD_LOGIC;
		buzzer : OUT STD_LOGIC
		);
END alarme_automotivo_2;

ARCHITECTURE behavior OF alarme_automotivo_2 IS
	SIGNAL p, i, f, alarme : STD_LOGIC;
BEGIN
	p <= NOT key_porta;
	i <= NOT key_ignicao;
	f <= NOT key_farois;
	
	alarme <= (f AND (NOT i)) OR (p AND i);
	buzzer <= NOT alarme;
END behavior;
		