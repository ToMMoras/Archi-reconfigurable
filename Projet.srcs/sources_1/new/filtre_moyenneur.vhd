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

    signal p0_s, p1_s, p2_s, p3_s : STD_LOGIC_VECTOR(taille_pixel downto 0) := (others => '0');

    signal s1_s : unsigned(taille_apres_premiere_somme downto 0);
    signal s2_s : unsigned(taille_apres_premiere_somme downto 0);
    signal s3_s : unsigned(taille_apres_deuxieme_somme downto 0);

    signal pixel_resultat_s : STD_LOGIC_VECTOR(taille_pixel downto 0) := (others => '0');
    signal valid_s : STD_LOGIC := '0';
    signal compteur_s : integer range 0 to 4 := 0;
    signal compteur_fenetre_s : integer range 0 to 16381 := 0;

    type LISTE_ETAT is (ETAT1, ETAT2, ETAT3, ETAT4, ETAT5);
    signal ETATG : LISTE_ETAT ;

begin

s1_s <= p0_s + p1_s;
s2_s <= p2_s + p3_s;

s3_s <= s1_s + s2_s;

connection : process(clk, reset)
begin

    if reset = '1' then

        ETATG <= ETAT1;
        compteur_s <= 0;
        compteur_fenetre_s <= 0;

        p0_s <= (others => '0');
        p1_s <= (others => '0');
        p2_s <= (others => '0');
        p3_s <= (others => '0');

        pixel_resultat_s <= (others => '0');
        valid_s <= '0';

    elsif rising_edge(clk) then

        case ETATG is

            when ETAT1 =>

                valid_s <= '0';
                compteur_s <= 0;
                compteur_fenetre_s <= 0;

                if en = '1' then
                    ETATG <= ETAT2;
                else
                    ETATG <= ETAT1;
                end if;

            when ETAT2 =>

                if compteur_s < 3 
                then ETATG <= ETAT3;
                    if compteur_s < 3 then
                        compteur_s <= compteur_s + 1;
                    end if;
                else ETATG <= ETAT2;
                end if;

            when ETAT3 =>
                if en = '1' then
                    p3_s <= p2_s;
                    p2_s <= p1_s;
                    p1_s <= p0_s;
                    p0_s <= pixel_in;

                    if compteur_s < 3 then
                        compteur_s <= compteur_s + 1;
                    end if;
                end if;

                if compteur_fenetre_s < 16381 then
                    ETATG <= ETAT4;
                else
                    ETATG <= ETAT3;
                end if;

            when ETAT4 =>

                pixel_resultat_s <= std_logic_vector(s3_s(9 downto 2));
                valid_s <= '1';

                if en = '0' then
                    ETATG <= ETAT5;
                else
                    ETATG <= ETAT4;
                end if;

            when ETAT5 =>

                valid_s <= '0';

                if compteur_fenetre_s < 16381 then
                    compteur_fenetre_s <= compteur_fenetre_s + 1;
                    ETATG <= ETAT2;
                else
                    ETATG <= ETAT1;
                end if;

            when others =>

                ETATG <= ETAT1;

        end case;

    end if;

end process;