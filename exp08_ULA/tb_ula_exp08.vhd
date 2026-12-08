library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_ula_exp08 is
end entity;

architecture sim of tb_ula_exp08 is

    signal clk   : std_logic := '0';
    signal reset : std_logic := '0';
    signal key1  : std_logic := '1';
    signal key2  : std_logic := '1';
    signal key3  : std_logic := '1';
    
    signal led0  : std_logic; -- c_out
    signal led1  : std_logic; -- over
    signal led2  : std_logic; -- S1
    signal led3  : std_logic; -- S0
    signal dig   : std_logic_vector(7 downto 0);
    signal sel   : std_logic_vector(5 downto 0);

    constant CLK_PERIOD : time := 20 ns;  -- 50 MHz
    constant PRESS_TIME : time := 250 ns; -- Maior que DEBOUNCE_MAX (10 * 20 ns = 200 ns)

    procedure clicar(signal btn : out std_logic; vezes : integer := 1) is
    begin
        for i in 1 to vezes loop
            btn <= '0';
            wait for PRESS_TIME;
            btn <= '1';
            wait for PRESS_TIME;
        end loop;
    end procedure;

begin

    DUT: entity work.ula_exp08
        generic map(
            DEBOUNCE_MAX => 10,
            MUX_MAX      => 5
        )
        port map(
            clk   => clk,
            reset => reset,
            key1  => key1,
            key2  => key2,
            key3  => key3,
            led0  => led0,
            led1  => led1,
            led2  => led2,
            led3  => led3,
            dig   => dig,
            sel   => sel
        );

    clk_process: process
    begin
        clk <= '0';
        wait for CLK_PERIOD / 2;
        clk <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    stim_proc: process
    begin
        -- 1. RESET INICIAL
        reset <= '0';
        wait for 100 ns;
        reset <= '1';
        wait for PRESS_TIME;

        -- 2. SOMA SIMPLES (SS = 00): 3 + 2 = 5 (c_out = 0, over = 0)
        clicar(key1, 3); -- A = 3
        clicar(key2, 2); -- B = 2
        wait for 400 ns;

        -- 3. SOMA COM OVERFLOW (SS = 00): 7 + 5 = -4 (c_out = 0, over = 1)
        clicar(key1, 4); -- A = 7
        clicar(key2, 3); -- B = 5
        wait for 400 ns;

        -- 4. RESET NO MEIO DO TESTE (zera A, B, SS e apaga o overflow na hora)
        reset <= '0';
        wait for 150 ns;
        reset <= '1';
        wait for PRESS_TIME;

        -- 5. SUBTRACAO POSITIVA (SS = 01): 4 - 2 = 2 (c_out = 1, over = 0)
        clicar(key3, 1); -- SS = 01 (Subtração)
        clicar(key1, 4); -- A = 4
        clicar(key2, 2); -- B = 2
        wait for 400 ns;

        -- 6. SUBTRACAO NEGATIVA (SS = 01): 4 - 6 = -2 (c_out = 0, over = 0)
        clicar(key2, 4); -- B = 6
        wait for 400 ns;

        -- 7. SUBTRACAO COM OVERFLOW (SS = 01): -6 (1010) - 6 (0110) = 4 (over = 1)
        clicar(key1, 6); -- A vai de 4 para 10 ("1010" = -6 em C2)
        wait for 400 ns;

        -- 8. OPERACAO LOGICA AND (SS = 10): 1010 AND 0110 = 0010 (2)
        clicar(key3, 1); -- SS = 10
        wait for 400 ns;

        -- 9. OPERACAO LOGICA OR (SS = 11): 1010 OR 0110 = 1110 (-2 em signed / E em hex)
        clicar(key3, 1); -- SS = 11
        wait for 400 ns;

        report "FIM DA SIMULACAO!" severity note;
        wait;
    end process;

end architecture;