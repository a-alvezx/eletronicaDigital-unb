library IEEE;
use IEEE.std_logic_1164.all;

entity decodificador_de_prioridade is
	port (p0 : in STD_LOGic;
			p1 : in STD_LOGic;
			p2 : in Std_LOGic;
			p3 : in STD_LOGic;
			x1 : out STD_LOGic;
			x0 : out STD_LOGic;
			int : out STD_LOGic);
end decodificador_de_prioridade;
	
	architecture fluxo_de_dados of decodificador_de_prioridade is
	begin
		int <= (not p0) or (not p1) or (not p2) or (not p3);
		x1 <= p0 and p1;
		x0 <= p0 and ((not p1) or p2);
		
	end fluxo_de_dados;
