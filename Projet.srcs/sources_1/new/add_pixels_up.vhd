----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02.12.2020 15:39:32
-- Design Name: 
-- Module Name: add_pixels - add_pixels_arch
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
use IEEE.STD_LOGIC_arith.ALL;
use IEEE.STD_LOGIC_unsigned.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity add_pixels is
    Port ( A : in STD_LOGIC_VECTOR (7 downto 0);
         B : in STD_LOGIC_VECTOR (7 downto 0);
         S : out STD_LOGIC_VECTOR (8 downto 0));
end add_pixels;

architecture add_pixels_arch of add_pixels is

begin

    S <= ('0'&A) + ('0'&B);


    --S <= (A(7)&A) + (B(7)&B); --Pour mémo pour add nombres signés

end add_pixels_arch;

--Pour alternative considérer
--A_fortmat <= ('0'&A);
--B_fortmat <= ('0'&B);

---------------------------------------
--Autre alternative pour add nb signés:
---------------------------------------
--library IEEE;
--use IEEE.STD_LOGIC_1164.ALL;
--use IEEE.STD_LOGIC_arith.ALL;
--use IEEE.STD_LOGIC_unsigned.ALL;

--entity add_pixels is
--    Port ( A_fortmat : in signed (8 downto 0);
--           B_fortmat : in signed (8 downto 0);
--           S : out signed (8 downto 0));
--end add_pixels;

--architecture add_pixels_arch of add_pixels is

--begin

--S <= A_fortmat + B_fortmat;



--end add_pixels_arch;


---------------------------------------
--Idée pour somme des pixels en pipeline:
---------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_arith.ALL;
use IEEE.STD_LOGIC_unsigned.ALL;


entity add_pixels_pipeline is
    Port (
        CLK : in std_logic;
        A : in STD_LOGIC_VECTOR (7 downto 0);
        B : in STD_LOGIC_VECTOR (7 downto 0);
        C : in STD_LOGIC_VECTOR (7 downto 0);
        D : in STD_LOGIC_VECTOR (7 downto 0);
        S : out STD_LOGIC_VECTOR (9 downto 0);
        S_norm: out STD_LOGIC_VECTOR (7 downto 0));
end add_pixels_pipeline;

architecture add_pixels_pipeline_arch of add_pixels_pipeline is

    signal temp1_1: STD_LOGIC_VECTOR (8 downto 0);
    signal temp1_2: STD_LOGIC_VECTOR (8 downto 0);
    signal temp2_1: STD_LOGIC_VECTOR (9 downto 0);
    signal A_fortmat: STD_LOGIC_VECTOR (8 downto 0);

begin

    A_fortmat <= ('0'&A);

    sum :process (CLK)

    begin
        if (rising_edge(CLK)) then
            temp1_1 <= A_fortmat + ('0'&B);
            temp1_2 <= ('0'&C) + ('0'&D);
            temp2_1 <= (temp1_1(8)&temp1_1) + (temp1_2(8)&temp1_2);
        end if;

    end process;

    S <= temp2_1;
    S_norm <= temp2_1(9 downto 2);

end add_pixels_pipeline_arch;
