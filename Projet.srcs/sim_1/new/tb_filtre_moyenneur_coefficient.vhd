----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 15.12.2026 16:00:19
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_filtre_moyenneur_coefficient is
    --  Port ( );
end tb_filtre_moyenneur_coefficient;

architecture Behavioral of tb_filtre_moyenneur_coefficient is

    component filtre_moyenneur_coefficient
        Port (
            clk : in  STD_LOGIC;
            reset : in  STD_LOGIC;
            en : in  STD_LOGIC;

            pixel_in : in STD_LOGIC_VECTOR(7 downto 0);
            pixel_out : out STD_LOGIC_VECTOR(7 downto 0);

            coefficient_0 : in STD_LOGIC_VECTOR(3 downto 0);
            coefficient_1 : in STD_LOGIC_VECTOR(3 downto 0);
            coefficient_2 : in STD_LOGIC_VECTOR(3 downto 0);
            coefficient_3 : in STD_LOGIC_VECTOR(3 downto 0);

            valid_out : out STD_LOGIC
        );
    end component;

    constant PIXEL_COUNT_C  : integer := 16384;

    constant clock_period : time := 20 ns;

    type pixel_array_t is array (0 to PIXEL_COUNT_C-1)
 of STD_LOGIC_VECTOR(7 downto 0);

    signal clk_s       : STD_LOGIC := '0';
    signal reset_s     : STD_LOGIC := '0';
    signal en_s        : STD_LOGIC := '0';

    signal pixel_in_s  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal pixel_out_s : STD_LOGIC_VECTOR(7 downto 0);

    signal coefficient_0_s : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal coefficient_1_s : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal coefficient_2_s : STD_LOGIC_VECTOR(3 downto 0) := "0100";
    signal coefficient_3_s : STD_LOGIC_VECTOR(3 downto 0) := "0000";

    signal valid_out_s : STD_LOGIC;

begin

    UUT : filtre_moyenneur_coefficient
        port map (
            clk => clk_s,
            reset => reset_s,
            en => en_s,

            pixel_in => pixel_in_s,
            pixel_out => pixel_out_s,

            coefficient_0 => coefficient_0_s,
            coefficient_1 => coefficient_1_s,
            coefficient_2 => coefficient_2_s,
            coefficient_3 => coefficient_3_s,

            valid_out => valid_out_s
        );


    horloge : process
    begin
        clk_s <= '0';
        wait for clock_period / 2;
        clk_s <= '1';
        wait for clock_period / 2;
    end process;

    simulation : process

        file image_file  : TEXT;
        file output_file : TEXT;

        variable L_in  : LINE;
        variable L_out : LINE;

        variable pixel_data : pixel_array_t;

    begin

        file_open(image_file, "Lena128x128g_8bits_r.dat", READ_MODE);

        for i in 0 to PIXEL_COUNT_C-1 loop
            readline(image_file, L_in);
            read(L_in, pixel_data(i));
        end loop;

        file_close(image_file);

        coefficient_0_s <= "0000";
        coefficient_1_s <= "0100";
        coefficient_2_s <= "0000";
        coefficient_3_s <= "0000";

        file_open(output_file, "Lena_filtre_v0400.dat", WRITE_MODE);

        reset_s <= '1';
        en_s <= '0';

        wait until rising_edge(clk_s);
        wait for 1 ns;

        reset_s <= '0';
        en_s <= '1';

        wait until rising_edge(clk_s);
        wait for 1 ns;

        for i in 0 to 3 loop
            pixel_in_s <= pixel_data(i);
            wait until rising_edge(clk_s);
            wait for 1 ns;
        end loop;

        wait until valid_out_s = '1';
        wait for 1 ns;

        write(L_out, pixel_out_s);
        writeline(output_file, L_out);

        for i in 4 to PIXEL_COUNT_C-1 loop

            pixel_in_s <= pixel_data(i);

            wait until rising_edge(clk_s);
            wait for 1 ns;

            wait until valid_out_s = '1';
            wait for 1 ns;

            write(L_out, pixel_out_s);
            writeline(output_file, L_out);

        end loop;

        en_s <= '0';
        file_close(output_file);

        wait;

    end process;

end Behavioral;