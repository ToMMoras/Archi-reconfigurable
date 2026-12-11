----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11.12.2026 13:42:06
-- Design Name: 
-- Module Name: tb_cache_5_pixels - Behavioral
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

entity tb_cache_5_pixels is
--  Port ( );
end tb_cache_5_pixels;

architecture Behavioral of tb_cache_5_pixels is


    signal clk_s : STD_LOGIC := '0';
    signal reset_s : STD_LOGIC := '0';
    signal en_s : STD_LOGIC := '0';

    signal pixel_in_s : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');

    signal p0_s : STD_LOGIC_VECTOR(7 downto 0);
    signal p1_s : STD_LOGIC_VECTOR(7 downto 0);
    signal p2_s : STD_LOGIC_VECTOR(7 downto 0);
    signal p3_s : STD_LOGIC_VECTOR(7 downto 0);
    signal p4_s : STD_LOGIC_VECTOR(7 downto 0);

begin

    UUT : entity work.cache_5_pixels
        port map (
            clk => clk_s,
            reset => reset_s,
            en => en_s,
            pixel_in => pixel_in_s,

            p0 => p0_s,
            p1 => p1_s,
            p2 => p2_s,
            p3 => p3_s,
            p4 => p4_s
        );

    process
    begin
        clk_s <= '0';
        wait for 5 ns;

        clk_s <= '1';
        wait for 5 ns;
    end process;

    process
    begin

        reset_s <= '1';
        en_s    <= '0';

        wait for 20 ns;

        assert p0_s = x"00" and
               p1_s = x"00" and
               p2_s = x"00" and
               p3_s = x"00" and
               p4_s = x"00";

        reset_s <= '0';
        en_s    <= '1';

        pixel_in_s <= x"0A";
        wait until rising_edge(clk_s);
        wait for 1 ns;

        assert p0_s = x"0A";

        pixel_in_s <= x"14";
        wait until rising_edge(clk_s);
        wait for 1 ns;

        assert p0_s = x"14" and
               p1_s = x"0A";


        pixel_in_s <= x"1E";
        wait until rising_edge(clk_s);
        wait for 1 ns;


        pixel_in_s <= x"28";
        wait until rising_edge(clk_s);
        wait for 1 ns;


        pixel_in_s <= x"32";
        wait until rising_edge(clk_s);
        wait for 1 ns;

        assert p0_s = x"32" and
               p1_s = x"28" and
               p2_s = x"1E" and
               p3_s = x"14" and
               p4_s = x"0A";

        pixel_in_s <= x"3C";
        wait until rising_edge(clk_s);
        wait for 1 ns;

        assert p0_s = x"3C" and
               p1_s = x"32" and
               p2_s = x"28" and
               p3_s = x"1E" and
               p4_s = x"14";


        en_s <= '0';
        pixel_in_s <= x"FF";

        wait until rising_edge(clk_s);
        wait for 1 ns;

        assert p0_s = x"3C" and
               p1_s = x"32" and
               p2_s = x"28" and
               p3_s = x"1E" and
               p4_s = x"14";
               
        wait;

    end process;

end Behavioral;
