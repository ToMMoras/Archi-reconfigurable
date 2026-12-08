----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08.12.2026 16:21:51
-- Design Name: 
-- Module Name: tb_top - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_top is
--  Port ( );
end tb_top;

architecture Behavioral of tb_top is

    signal CLK   : STD_LOGIC := '0';
    signal RESET : STD_LOGIC :='0';
    signal D1    : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal Q1    : STD_LOGIC_VECTOR(7 downto 0);
    signal en1   : STD_LOGIC := '0';

begin

    -- Horloge de periode 10 ns
    CLK <= not CLK after 5 ns;

    -- Instance du module TOP
    UUT: entity work.top
        port map (
            CLK   => CLK,
            RESET => RESET,
            D1    => D1,
            Q1    => Q1,
            en1   => en1
        );

    process
    begin

        -- TEST 1 : RESET
        RESET <= '1';
        wait for 1 ns;
        wait until rising_edge(CLK);
        wait for 1 ns;

        assert Q1 = x"00"
            report "Erreur RESET"
            severity error;

        -- TEST 2 : Envoi du pixel 25
        RESET <= '0';
        en1 <= '1';
        D1 <= x"25";

        wait until rising_edge(CLK);
        wait for 1 ns;

        assert Q1 = x"00"
            report "Erreur : retard premier cycle"
            severity error;

        wait until rising_edge(CLK);
        wait for 1 ns;

        assert Q1 = x"25"
            report "Erreur : retard deuxieme cycle"
            severity error;

        -- TEST 3 : Blocage avec EN = 0
        en1 <= '0';
        D1 <= x"FF";

        wait until rising_edge(CLK);
        wait for 1 ns;

        assert Q1 = x"25"
            report "Erreur : memorisation"
            severity error;

        wait until rising_edge(CLK);
        wait for 1 ns;

        assert Q1 = x"25"
            report "Erreur : conservation de la donnee"
            severity error;

        report "TOUS LES TESTS SONT REUSSIS !" severity note;

        wait;

    end process;

end Behavioral;
