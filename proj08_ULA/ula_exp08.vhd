library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ula is
	port(
		A     : in  std_logic_vector(3 downto 0);
		B     : in  std_logic_vector(3 downto 0);
		SS    : in  std_logic_vector(1 downto 0);
		F     : out std_logic_vector(3 downto 0);
		over  : out std_logic;
		c_out : out std_logic
	);
end entity;

architecture comportamento_ula of ula is
begin
	process(A, B, SS)
		variable soma_5b : unsigned(4 downto 0);
		variable subt_5b : unsigned(4 downto 0);
		variable res     : std_logic_vector(3 downto 0);
	begin
		soma_5b := ('0' & unsigned(A)) + ('0' & unsigned(B));
		subt_5b := ('0' & unsigned(A)) + ('0' & unsigned(not B)) + 1;

		F     <= (others => '0');
		over  <= '0';
		c_out <= '0';

		case SS is
			when "00" => -- SOMA (A + B) em C2
				res   := std_logic_vector(soma_5b(3 downto 0));
				F     <= res;
				c_out <= soma_5b(4);
				if (A(3) = B(3)) and (res(3) /= A(3)) then
					over <= '1';
				end if;

			when "01" => -- SUBTRAÇÃO (A - B) em C2
				res   := std_logic_vector(subt_5b(3 downto 0));
				F     <= res;
				c_out <= subt_5b(4);
				if (A(3) /= B(3)) and (res(3) /= A(3)) then
					over <= '1';
				end if;

			when "10" => -- AND bit a bit
				F <= A and B;

			when others => -- OR bit a bit ("11")
				F <= A or B;
		end case;
	end process;
end architecture;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ula_exp08 is 
	generic (
		DEBOUNCE_MAX : integer := 1000000;
		MUX_MAX      : integer := 50000
	);
	port(
		clk   : in  std_logic;
		reset : in  std_logic;
		key1  : in  std_logic;
		key2  : in  std_logic;
		key3  : in  std_logic;
		led0  : out std_logic;
		led1  : out std_logic;
		led2  : out std_logic;
		led3  : out std_logic;
		dig   : out std_logic_vector(7 downto 0);
		sel   : out std_logic_vector(5 downto 0)
	);
end entity;

architecture comportamento of ula_exp08 is
	signal A  : unsigned(3 downto 0) := "0000";
	signal B  : unsigned(3 downto 0) := "0000";
	signal SS : unsigned(1 downto 0) := "00";
	
	signal F     : std_logic_vector(3 downto 0);
	signal over  : std_logic;
	signal c_out : std_logic;
	
	signal contador  : integer range 0 to DEBOUNCE_MAX := 0;
	signal anterior1 : std_logic := '1';
	signal anterior2 : std_logic := '1';
	signal anterior3 : std_logic := '1';
	
	signal contador_scan : integer range 0 to MUX_MAX := 0;
	signal indice        : integer range 0 to 5 := 0;
	
	type tipo_segs is array (0 to 5) of std_logic_vector(6 downto 0);
	signal seg_digito : tipo_segs;
	
	constant APAGADO : std_logic_vector(6 downto 0) := "1111111";
	constant MENOS   : std_logic_vector(6 downto 0) := "0111111"; -- apenas segmento g
	
	function hex_para_seg(x : std_logic_vector(3 downto 0)) return std_logic_vector is
	begin
		case x is
			when "0000" => return "1000000"; -- 0
			when "0001" => return "1111001"; -- 1
			when "0010" => return "0100100"; -- 2
			when "0011" => return "0110000"; -- 3
			when "0100" => return "0011001"; -- 4
			when "0101" => return "0010010"; -- 5
			when "0110" => return "0000010"; -- 6
			when "0111" => return "1111000"; -- 7
			when "1000" => return "0000000"; -- 8
			when "1001" => return "0010000"; -- 9
			when "1010" => return "0001000"; -- A
			when "1011" => return "0000011"; -- b
			when "1100" => return "1000110"; -- C
			when "1101" => return "0100001"; -- d
			when "1110" => return "0000110"; -- E
			when others => return "0001110"; -- F
		end case;
	end function;
begin
	unidade: entity work.ula
		port map(
			A     => std_logic_vector(A),
			B     => std_logic_vector(B),
			SS    => std_logic_vector(SS),
			F     => F,
			over  => over,
			c_out => c_out
		);
		
	process(clk, reset)
	begin
		if reset = '0' then
			A  <= "0000";
			B  <= "0000";
			SS <= "00";
			contador  <= 0;
			anterior1 <= '1';
			anterior2 <= '1';
			anterior3 <= '1';
		elsif rising_edge(clk) then
			if contador = DEBOUNCE_MAX - 1 then
				contador <= 0;
				if key1 = '0' and anterior1 = '1' then
					A <= A + 1;
				end if;
				if key2 = '0' and anterior2 = '1' then
					B <= B + 1;
				end if;
				if key3 = '0' and anterior3 = '1' then
					SS <= SS + 1;
				end if;
				anterior1 <= key1;
				anterior2 <= key2;
				anterior3 <= key3;
			else
				contador <= contador + 1;
			end if;
		end if;
	end process;
	
	led0 <= c_out;
	led1 <= over;
	led2 <= SS(1);
	led3 <= SS(0);

	-- Display: [Sinal A] [A] [Sinal B] [B] [Sinal Resultado] [Resultado]
	process(A, B, SS, F)
		variable val_a, val_b, val_f : integer range -8 to 7;
		variable mag_a, mag_b, mag_f : std_logic_vector(3 downto 0);
	begin
		val_a := to_integer(signed(A));
		val_b := to_integer(signed(B));
		val_f := to_integer(signed(F));

		mag_a := std_logic_vector(to_unsigned(abs(val_a), 4));
		mag_b := std_logic_vector(to_unsigned(abs(val_b), 4));
		mag_f := std_logic_vector(to_unsigned(abs(val_f), 4));

		case SS is
			when "00" | "01" => -- Modo aritmético (Complemento de 2 com sinal)
				-- Dígitos 5 e 4: Sinal A e A
				if val_a < 0 then
					seg_digito(5) <= MENOS;
				else
					seg_digito(5) <= APAGADO;
				end if;
				seg_digito(4) <= hex_para_seg(mag_a);

				-- Dígitos 3 e 2: Sinal B e B
				if val_b < 0 then
					seg_digito(3) <= MENOS;
				else
					seg_digito(3) <= APAGADO;
				end if;
				seg_digito(2) <= hex_para_seg(mag_b);

				-- Dígitos 1 e 0: Sinal Resultado e Resultado
				if val_f < 0 then
					seg_digito(1) <= MENOS;
				else
					seg_digito(1) <= APAGADO;
				end if;
				seg_digito(0) <= hex_para_seg(mag_f);

			when others => -- Modo lógico ("10" AND, "11" OR): sem sinal, hex puro
				seg_digito(5) <= APAGADO;
				seg_digito(4) <= hex_para_seg(std_logic_vector(A));

				seg_digito(3) <= APAGADO;
				seg_digito(2) <= hex_para_seg(std_logic_vector(B));

				seg_digito(1) <= APAGADO;
				seg_digito(0) <= hex_para_seg(F);
		end case;
	end process;

	process(clk, reset)
	begin
		if reset = '0' then
			contador_scan <= 0;
			indice        <= 0;
		elsif rising_edge(clk) then
			if contador_scan = MUX_MAX - 1 then
				contador_scan <= 0;
				if indice = 5 then
					indice <= 0;
				else
					indice <= indice + 1;
				end if;
			else
				contador_scan <= contador_scan + 1;
			end if;
		end if;
	end process;
	
	process(indice, seg_digito)
	begin
		sel         <= "111111";
		sel(indice) <= '0';
		dig         <= '1' & seg_digito(indice);
	end process;
end architecture;