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

        pixel_in : in STD_LOGIC_VECTOR(7 downto 0);

        pixel_out : out STD_LOGIC_VECTOR(7 downto 0);
        
        valid_out : out std_logic
        );

end filtre_moyenneur;

architecture behavorial of filtre_moyenneur is
    
    constant taille_pixel : integer := 7; 
    constant taille_apres_premiere_somme : integer := 8; 
    constant taille_apres_deuxieme_somme : integer := 9; 
    
    type etat_type is (ATTENTE, REMPLISSAGE, CALCUL_1, CALCUL_2, SORTIE, DECALAGE, FIN);
    
    signal etat_s : etat_type := ATTENTE;

    signal p0_s, p1_s, p2_s, p3_s : STD_LOGIC_VECTOR(taille_pixel downto 0) := (others => '0');

    signal compteur_s : integer range 0 to 4 := 0;

    signal compteur_fenetre_s : integer range 0 to 16381 := 0;

    signal s1_s : unsigned(taille_apres_premiere_somme downto 0);
    signal s2_s : unsigned(taille_apres_premiere_somme downto 0);
    signal s3_s : unsigned(taille_apres_deuxieme_somme downto 0);

    signal pixel_resultat_s : STD_LOGIC_VECTOR(taille_pixel downto 0) := (others => '0');
    signal valid_s : STD_LOGIC := '0';
    
begin

    process(clk)
    begin
        if rising_edge(clk) then

            if reset = '1' then

                etat_s <= ATTENTE;
                compteur_s <= 0;
                compteur_fenetre_s <= 0;

                p0_s <= (others => '0');
                p1_s <= (others => '0');
                p2_s <= (others => '0');
                p3_s <= (others => '0');

                s1_s <= (others => '0');
                s2_s <= (others => '0');
                s3_s <= (others => '0');

                pixel_resultat_s <= (others => '0');
                valid_s <= '0';

            else

                valid_s <= '0';

                case etat_s is

                    when ATTENTE =>
                        if en = '1' then
                            compteur_s <= 0;
                            compteur_fenetre_s <= 0;
                            etat_s <= REMPLISSAGE;
                        end if;

                    when REMPLISSAGE =>
                        if en = '1' then

                            case compteur_s is

                                when 0 =>
                                    p0_s <= pixel_in;
                                    compteur_s <= 1;

                                when 1 =>
                                    p1_s <= pixel_in;
                                    compteur_s <= 2;

                                when 2 =>
                                    p2_s <= pixel_in;
                                    compteur_s <= 3;

                                when 3 =>
                                    p3_s <= pixel_in;
                                    compteur_s <= 4;
                                    etat_s <= CALCUL_1;

                                when others =>
                                    null;

                            end case;
                        end if;
                        
                    
                    when CALCUL_1 =>

                        s1_s <= resize(unsigned(p0_s), s1_s'length)
 + resize(unsigned(p1_s), s1_s'length );

                        s2_s <= resize(unsigned(p2_s), s2_s'length)
 + resize(unsigned(p3_s), s2_s'length);

                        etat_s <= CALCUL_2;

                    when CALCUL_2 =>

                        s3_s <= resize(s1_s, s3_s'length)
 + resize(s2_s, s3_s'length );

                        etat_s <= SORTIE;

                    when SORTIE =>

                        pixel_resultat_s <= STD_LOGIC_VECTOR(s3_s(taille_apres_deuxieme_somme downto 2));
                        valid_s <= '1';

                        compteur_fenetre_s <= compteur_fenetre_s + 1;

                        if compteur_fenetre_s = 16380 then
                            etat_s <= FIN;
                        else
                            etat_s <= DECALAGE;
                        end if;

                    when DECALAGE =>

                        if en = '1' then

                            p0_s <= p1_s;
                            p1_s <= p2_s;
                            p2_s <= p3_s;
                            p3_s <= pixel_in;

                            etat_s <= CALCUL_1;

                        end if;

                    when FIN =>
                        null;

                end case;

            end if;
        end if;
    end process;

    pixel_out <= pixel_resultat_s;
    valid_out <= valid_s;

end behavorial;