----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08.12.2026 16:13:51
-- Design Name: 
-- Module Name: FlipFlop - Behavioral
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

entity FlipFlop is
    Port (
        D : in  STD_LOGIC_VECTOR(7 downto 0);
        Q : out STD_LOGIC_VECTOR(7 downto 0);
        clk : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        en : in  STD_LOGIC
    );
end FlipFlop;

architecture Behavioral of FlipFlop is

    signal reg : STD_LOGIC_VECTOR(7 downto 0);

begin

    process(clk,reset)
    begin
        if (reset ='1') then reg <= (others => '0');
        elsif rising_edge(clk) then

            if  en = '1' then
                reg <= D;

            end if;

        end if;
    end process;

    Q <= reg;

end Behavioral;
