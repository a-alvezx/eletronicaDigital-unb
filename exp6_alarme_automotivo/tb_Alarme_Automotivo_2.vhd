LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_alarme_automotivo_2 IS
END tb_alarme_automotivo_2;

ARCHITECTURE behavior OF tb_alarme_automotivo_2 IS
	COMPONENT alarme_automotivo_2
		PORT (
			key_porta: IN STD_LOGIC;
			key_ignicao: IN STD_LOGIC;
			key_farois: IN STD_LOGIC;
			buzzer: OUT STD_LOGIC
		);
	END COMPONENT;
	
	SIGNAL key_porta : STD_LOGIC := '1';
	SIGNAL key_ignicao : STD_LOGIC := '1';
	SIGNAL key_farois : STD_LOGIC := '1';
	SIGNAL buzzer: STD_LOGIC;T

	BEGIN
		uut: alarme_automotivo_2 PORT MAP (
			key_porta => key_porta,
			key_ignicao => key_ignicao,
			key_farois => key_farois,
			buzzer => buzzer
			);
			
		stim_proc: PROCESS
		BEGIN
			key_porta <= '1'; key_ignicao <= '1'; key_farois <= '1'; WAIT FOR 10 ns;
			key_porta <= '1'; key_ignicao <= '1'; key_farois <= '0'; WAIT FOR 10 ns;
			key_porta <= '1'; key_ignicao <= '0'; key_farois <= '1'; WAIT FOR 10 ns;
			key_porta <= '1'; key_ignicao <= '0'; key_farois <= '0'; WAIT FOR 10 ns;
			key_porta <= '0'; key_ignicao <= '1'; key_farois <= '1'; WAIT FOR 10 ns;
			key_porta <= '0'; key_ignicao <= '1'; key_farois <= '0'; WAIT FOR 10 ns;
			key_porta <= '0'; key_ignicao <= '0'; key_farois <= '1'; WAIT FOR 10 ns;
			key_porta <= '0'; key_ignicao <= '0'; key_farois <= '0'; WAIT FOR 10 ns;
			WAIT;
		END PROCESS;
END behavior;