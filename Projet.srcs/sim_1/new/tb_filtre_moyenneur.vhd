----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11.12.2026 15:42:09
-- Design Name: 
-- Module Name: tb_filtre_moyenneur - Behavioral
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
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_filtre_moyenneur is
--  Port ( );
end tb_filtre_moyenneur;

architecture Behavioral of tb_filtre_moyenneur is

    constant IMAGE_FILE_C : string := "Lena128x128g_8bits_r.dat";
    constant OUTPUT_FILE_C : string := "Lena_filtre.dat";

    signal clk_s       : STD_LOGIC := '0';
    signal reset_s     : STD_LOGIC := '0';
    signal en_s        : STD_LOGIC := '0';
    signal done_s      : STD_LOGIC := '0';

    signal p0_s        : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal p1_s        : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal p2_s        : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal p3_s        : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');

    signal pixel_out_s : STD_LOGIC_VECTOR(7 downto 0);

begin

    UUT : entity work.filtre_moyenneur
        port map (
            clk       => clk_s,
            reset     => reset_s,
            en        => en_s,
            p0        => p0_s,
            p1        => p1_s,
            p2        => p2_s,
            p3        => p3_s,
            pixel_out => pixel_out_s
        );
        
        process
            begin
                loop
                    clk_s <= '0';
                    wait for 5 ns;
                    clk_s <= '1';
                    wait for 5 ns;
                end loop;
        end process;
        
         process
            begin
                    reset_s  <= '1';
                    wait for 20 ns;
                    reset_s <= '0';
        end process;
        
end Behavioral;