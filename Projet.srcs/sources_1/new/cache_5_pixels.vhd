----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11.12.2026 13:31:24
-- Design Name: 
-- Module Name: cache_5_pixels - Behavioral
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

entity cache_5_pixels is
    Port (
        clk: in  STD_LOGIC;
        reset: in  STD_LOGIC;
        en: in  STD_LOGIC;
        pixel_in: in  STD_LOGIC_VECTOR(7 downto 0);

        p0 : out STD_LOGIC_VECTOR(7 downto 0);
        p1 : out STD_LOGIC_VECTOR(7 downto 0);
        p2 : out STD_LOGIC_VECTOR(7 downto 0);
        p3 : out STD_LOGIC_VECTOR(7 downto 0);
        p4 : out STD_LOGIC_VECTOR(7 downto 0)
    );
end cache_5_pixels;

architecture Behavioral of cache_5_pixels is
    signal reg0 : STD_LOGIC_VECTOR(7 downto 0);
    signal reg1 : STD_LOGIC_VECTOR(7 downto 0);
    signal reg2 : STD_LOGIC_VECTOR(7 downto 0);
    signal reg3 : STD_LOGIC_VECTOR(7 downto 0);
    signal reg4 : STD_LOGIC_VECTOR(7 downto 0);
    
begin
    process (clk, reset)
    begin 
         if reset = '1' then
            reg0 <= (others => '0');
            reg1 <= (others => '0');
            reg2 <= (others => '0');
            reg3 <= (others => '0');
            reg4 <= (others => '0');

        elsif rising_edge(clk) then
            if en = '1' then
                reg4 <= reg3;
                reg3 <= reg2;
                reg2 <= reg1;
                reg1 <= reg0;
                reg0 <= pixel_in;
            end if;
        end if;
    end process;

    p0 <= reg0;
    p1 <= reg1;
    p2 <= reg2;
    p3 <= reg3;
    p4 <= reg4;

end Behavioral;

-- rôle : mémoriser les 5 derniers pixels
--Flux de pixels entrant 10 20 30 40 50 60
--Un nouveau pixel arrive à chaque cycle.
-- Après le cinquième cycle p0 = 50 p1 =40 p2 =30 p3=40 p4=10
