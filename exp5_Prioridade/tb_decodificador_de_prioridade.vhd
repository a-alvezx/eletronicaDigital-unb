library IEEE;
use IEEE.std_logic_1164.all;

entity tb_decodificador_de_prioridade is
end tb_decodificador_de_prioridade;

architecture teste of tb_decodificador_de_prioridade is
	component decodificador_de_prioridade
	port(p0, p1, p2, p3 : in std_logic;
	x1, x0, int : out std_logic
	);
end component;

signal p0 : std_logic := '1';
signal p1 : std_logic := '1';
signal p2 : std_logic := '1';
signal p3 : std_logic := '1';
signal x1, x0, int : std_logic;

begin
	UUT: decodificador_de_prioridade port map (
	p0 => p0, p1 => p1, p2 => p2, p3 => p3,
	x1 => x1, x0 => x0, int => int);
	
processo_estimulos: process
begin
	p0 <= '1'; p1 <= '1'; p2 <= '1'; p3 <= '1'; wait for 20 ns;
	p0 <= '1'; p1 <= '1'; p2 <= '1'; p3 <= '0'; wait for 20 ns;
	p0 <= '1'; p1 <= '1'; p2 <= '0'; p3 <= '1'; wait for 20 ns;
	p0 <= '1'; p1 <= '1'; p2 <= '0'; p3 <= '0'; wait for 20 ns;
	p0 <= '1'; p1 <= '0'; p2 <= '1'; p3 <= '0'; wait for 20 ns;
	p0 <= '1'; p1 <= '0'; p2 <= '0'; p3 <= '0'; wait for 20 ns;
	p0 <= '0'; p1 <= '1'; p2 <= '1'; p3 <= '1'; wait for 20 ns;
	p0 <= '0'; p1 <= '0'; p2 <= '0'; p3 <= '0'; wait for 20 ns;
	
	wait;
	end process;
end Teste;
	