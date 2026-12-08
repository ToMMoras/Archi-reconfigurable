----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08.12.2026 16:57:28
-- Design Name: 
-- Module Name: tb_add_pixels - Behavioral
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

entity tb_add_pixels is
--  Port ( );
end tb_add_pixels;

architecture Behavioral of tb_add_pixels is

    signal A : STD_LOGIC_VECTOR(7 downto 0);
    signal B : STD_LOGIC_VECTOR(7 downto 0);
    signal S : STD_LOGIC_VECTOR(8 downto 0);

begin

    -- Instance de l'additionneur
    UUT: entity work.add_pixels
        port map (
            A => A,
            B => B,
            S => S
        );

    process
    begin

        -- TEST 1 : 10 + 20 = 30
        A <= x"0A";
        B <= x"14";

        wait for 10 ns;

        assert S = "000011110"
            report "ERREUR TEST 1"
            severity error;

        -- TEST 2 : 200 + 100 = 300
        A <= x"C8";
        B <= x"64";

        wait for 10 ns;

        assert S = "100101100"
            report "ERREUR TEST 2"
            severity error;

        -- TEST 3 : 255 + 255 = 510
        A <= x"FF";
        B <= x"FF";

        wait for 10 ns;

        assert S = "111111110"
            report "ERREUR TEST 3"
            severity error;

        -- TEST 4 : 0 + 0 = 0
        A <= x"00";
        B <= x"00";

        wait for 10 ns;

        assert S = "000000000"
            report "ERREUR TEST 4"
            severity error;

        report "TOUS LES TESTS SONT REUSSIS !" severity note;

        wait;

    end process;

end Behavioral;
