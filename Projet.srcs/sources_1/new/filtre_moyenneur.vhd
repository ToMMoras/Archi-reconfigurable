----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11.12.2020 15:03:00
-- Design Name: 
-- Module Name: filtre_moyenneur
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity filtre_moyenneur is

    Port (
        clk : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        en : in  STD_LOGIC;

        p0 : in  STD_LOGIC_VECTOR(7 downto 0);
        p1 : in  STD_LOGIC_VECTOR(7 downto 0);
        p2 : in  STD_LOGIC_VECTOR(7 downto 0);
        p3 : in  STD_LOGIC_VECTOR(7 downto 0);
        
        pixel_out : out STD_LOGIC_VECTOR(7 downto 0)
    );

end filtre_moyenneur;


architecture behavorial of filtre_moyenneur is

    signal s1_s : STD_LOGIC_VECTOR(8 downto 0);
    signal s2_s : STD_LOGIC_VECTOR(8 downto 0);
    signal s3_s : STD_LOGIC_VECTOR(9 downto 0);
    
begin

    process(clk)
    begin

        if rising_edge(clk) then

            if reset = '1' then

                s1_s <= (others => '0');
                s2_s <= (others => '0');

            elsif en = '1' then

                s1_s <= STD_LOGIC_VECTOR(
                    resize(unsigned(p0), 9) +
                    resize(unsigned(p1), 9)
                );

                s2_s <= STD_LOGIC_VECTOR(
                    resize(unsigned(p2), 9) +
                    resize(unsigned(p3), 9)
                );

            end if;

        end if;

    end process;

    process(clk)
    begin

        if rising_edge(clk) then

            if reset = '1' then

                s3_s <= (others => '0');

            elsif en = '1' then

                s3_s <= STD_LOGIC_VECTOR(
                    resize(unsigned(s1_s), 10) +
                    resize(unsigned(s2_s), 10)
                );

            end if;

        end if;

    end process;

    pixel_out <= s3_s(9 downto 2);

end behavorial;
