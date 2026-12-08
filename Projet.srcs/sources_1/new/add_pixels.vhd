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

---------------------------------------
--Autre alternative pour add nb signés:
---------------------------------------
--library IEEE;
--use IEEE.STD_LOGIC_1164.ALL;
--use IEEE.STD_LOGIC_arith.ALL;
--use IEEE.STD_LOGIC_unsigned.ALL;

--entity add_pixels is
--    Port ( A : in signed (8 downto 0);
--           B : in signed (8 downto 0);
--           S : out signed (8 downto 0));
--end add_pixels;

--architecture add_pixels_arch of add_pixels is

--begin

--S <= A + B;



--end add_pixels_arch;
