----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 15.12.2020 14:06:00
-- Design Name: 
-- Module Name: filtre_moyenneur_coefficient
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
use IEEE.std_logic_unsigned.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity filtre_moyenneur_coefficient is

    Port (
        clk : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        start : in  STD_LOGIC;

        pixel_in : in STD_LOGIC_VECTOR(7 downto 0);

        coefficient_0 : in std_logic_vector (3 downto 0);
        coefficient_1 : in std_logic_vector (3 downto 0);
        coefficient_2 : in std_logic_vector (3 downto 0);
        coefficient_3 : in std_logic_vector (3 downto 0);

        moyenne_s : out std_logic_vector (7 downto 0);
        result_av : out std_logic
    );

end filtre_moyenneur_coefficient;

architecture behavorial of filtre_moyenneur_coefficient is

    signal p0_s, p1_s, p2_s, p3_s : STD_LOGIC_VECTOR(7 downto 0);

    signal p0_xs : std_logic_vector(11 downto 0);
    signal p1_xs : std_logic_vector(11 downto 0);
    signal p2_xs : std_logic_vector(11 downto 0);
    signal p3_xs : std_logic_vector(11 downto 0);
    
    signal temp1_1 : std_logic_vector(12 downto 0);
    signal temp1_2 : std_logic_vector(12 downto 0);
    signal temp2_1 : std_logic_vector(13 downto 0);
    
    signal somme_coeff_s : std_logic_vector(5 downto 0);
    
    signal resultat_division_s : std_logic_vector(13 downto 0);
    
    signal compteur_s : integer range 0 to 3;
    signal compteur_pipeline_s : integer range 0 to 2;

    type LISTE_ETAT is (ETAT1, ETAT2, ETAT3, ETAT4, ETAT5);

    signal ETATG : LISTE_ETAT;

begin

    p0_xs <= p0_s * coefficient_0;
    p1_xs <= p1_s * coefficient_1;
    p2_xs <= p2_s * coefficient_2;
    p3_xs <= p3_s * coefficient_3;

    somme_coeff_s <= coefficient_0 + coefficient_1 + coefficient_2 + coefficient_3;
    
    process(clk, reset)
    begin

        if reset = '1' then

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

            temp1_1 <= p0_xs + p1_xs;
            temp1_2 <= p2_xs + p3_xs;

            temp2_1 <= temp1_1 + temp1_2;

        end if;
    end process;

    process(temp2_1, somme_coeff_s)
    begin

        if somme_coeff_s /= 0 then
            resultat_division_s <= temp2_1 / somme_coeff_s;
        else
            resultat_division_s <= (others => '0');
        end if;

    end process;

    moyenne_s <= std_logic_vector(resultat_division_s, 8);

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

                    if start = '1' then
                        compteur_s <= 1;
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
                            compteur_pipeline_s <= 0;
                            ETATG <= ETAT3;
                         end if;
                    end if;

                when ETAT3 =>

                    result_av <= '0';
                    if compteur_pipeline_s < 1 then
                        compteur_pipeline_s <= compteur_pipeline_s + 1;
                    else
                        compteur_pipeline_s <= 0;
                        result_av <= '1';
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