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
use IEEE.STD_LOGIC_arith.ALL;
use IEEE.STD_LOGIC_unsigned.ALL;
-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity filtre_moyenneur is

    Port (
        clk : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        start : in  STD_LOGIC;

        pixel_in : in STD_LOGIC_VECTOR(7 downto 0);

        moyenne_s : out STD_LOGIC_VECTOR(7 downto 0);

        result_av : out std_logic
    );

end filtre_moyenneur;

architecture behavorial of filtre_moyenneur is

    signal p0_s, p1_s, p2_s, p3_s : STD_LOGIC_VECTOR(7 downto 0);

    signal somme_complete_s : STD_LOGIC_VECTOR(9 downto 0);

    signal compteur_s : integer range 0 to 3;
    signal compteur_pipeline_s : integer range 0 to 1;

    type LISTE_ETAT is (ETAT1, ETAT2, ETAT3, ETAT4, ETAT5);
    signal ETATG : LISTE_ETAT;

    signal temp1_1: STD_LOGIC_VECTOR (8 downto 0);
    signal temp1_2: STD_LOGIC_VECTOR (8 downto 0);
    signal temp2_1: STD_LOGIC_VECTOR (9 downto 0);

begin

    process(clk, reset)
    begin
        if reset ='1' then
            p0_s <= (others => '0');
            p1_s <= (others => '0');
            p2_s <= (others => '0');
            p3_s <= (others => '0');

            temp1_1 <= (others => '0');
            temp1_2 <= (others => '0');
            temp2_1 <= (others => '0');

        elsif rising_edge(clk) then
            if start = '1' then
                p3_s <= p2_s;
                p2_s <= p1_s;
                p1_s <= p0_s;
                p0_s <= pixel_in;
            end if;

            temp1_1 <= ('0' & p0_s) + ('0' & p1_s);
            temp1_2 <= ('0' & p2_s) + ('0' & p3_s);
            temp2_1 <= ('0' & temp1_1) + ('0' & temp1_2);
        end if;

    end process;

    moyenne_s <= temp2_1(9 downto 2);

    connection : process(clk, reset)
    begin

        if reset = '1' then

            ETATG <= ETAT1;
            compteur_s <= 0;
            compteur_pipeline_s <= 0;
            result_av <= '0';

        elsif rising_edge(clk) then

            case ETATG is

                when ETAT1 =>
                    result_av <= '0';
                    compteur_s <= 0;
                    compteur_pipeline_s <= 0;

                    if start = '1' and reset = '0' then
                        ETATG <= ETAT2;
                    else
                        ETATG <= ETAT1;
                    end if;

                when ETAT2 =>

                    result_av <= '0';
                    if start = '1' then
                        if compteur_s < 3 then
                            compteur_s <= compteur_s + 1;
                        else
                            compteur_s <= 0;
                            compteur_pipeline_s <=0;
                            ETATG <= ETAT3;
                        end if;
                    end if;

                when ETAT3 =>
                    result_av <= '0';

                    if compteur_pipeline_s < 1 then
                        compteur_pipeline_s <= compteur_pipeline_s + 1;
                    else
                        compteur_pipeline_s <=0;
                        ETATG <= ETAT4;
                    end if;

                when ETAT4 =>

                    if start = '1' then
                        result_av <= '1';
                        ETATG <= ETAT4;
                    else
                        result_av <= '0';
                        ETATG <= ETAT5;
                    end if;

                when ETAT5 =>
                    result_av <= '0';
                    compteur_s <= 0;
                    compteur_pipeline_s <= 0;
                    ETATG <= ETAT1;

                when others =>
                    ETATG <= ETAT1;
                    result_av <= '0';

            end case;

        end if;

    end process;

end architecture behavorial;