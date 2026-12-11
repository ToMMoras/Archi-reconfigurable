----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11.12.2026 14:21:29
-- Design Name: 
-- Module Name: tb_cache_lena - Behavioral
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
use STD.TEXTIO.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_cache_lena is
--  Port ( );
end tb_cache_lena;

architecture Behavioral of tb_cache_lena is

    constant IMAGE_FILE_C : string := "Lena128x128g_8bits_r.dat";

    signal clk_s : STD_LOGIC := '0';
    signal reset_s : STD_LOGIC := '0';
    signal en_s : STD_LOGIC := '0';
    signal done_s : STD_LOGIC := '0';

    signal pixel_in_s : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');

    signal p0_s : STD_LOGIC_VECTOR(7 downto 0);
    signal p1_s : STD_LOGIC_VECTOR(7 downto 0);
    signal p2_s : STD_LOGIC_VECTOR(7 downto 0);
    signal p3_s : STD_LOGIC_VECTOR(7 downto 0);
    signal p4_s : STD_LOGIC_VECTOR(7 downto 0);

begin

    UUT : entity work.cache_5_pixels
        port map (
            clk      => clk_s,
            reset    => reset_s,
            en       => en_s,
            pixel_in => pixel_in_s,

            p0 => p0_s,
            p1 => p1_s,
            p2 => p2_s,
            p3 => p3_s,
            p4 => p4_s
        );


    process
    begin

        while done_s = '0' loop

            clk_s <= '0';
            wait for 5 ns;

            clk_s <= '1';
            wait for 5 ns;

        end loop;

        clk_s <= '0';
        wait;

    end process;


    process

        file image_file_v : TEXT;

        variable file_status_v : FILE_OPEN_STATUS;
        variable line_v        : LINE;

        variable pixel_text_v  : STRING(1 to 8);
        variable pixel_v       : STD_LOGIC_VECTOR(7 downto 0);

        variable pixel_count_v : INTEGER := 0;

    begin

        file_open(
            file_status_v,
            image_file_v,
            IMAGE_FILE_C,
            READ_MODE
        );

        assert file_status_v = OPEN_OK;



        reset_s <= '1';
        en_s    <= '0';

        wait for 20 ns;

        reset_s <= '0';
        en_s    <= '1';


        while not endfile(image_file_v) loop

            wait until falling_edge(clk_s);

            readline(image_file_v, line_v);

            read(line_v, pixel_text_v);

            for i in 1 to 8 loop
            
                assert (pixel_text_v(i) = '0') or
                       (pixel_text_v(i) = '1');
            
                pixel_v(8-i) := STD_LOGIC'VALUE("'" & pixel_text_v(i) & "'");
            
            end loop;
            
            pixel_in_s <= pixel_v;

            wait until rising_edge(clk_s);
            wait for 1 ns;

            pixel_count_v := pixel_count_v + 1;

            assert p0_s = pixel_v;


            case pixel_count_v is

                when 1 =>
                    assert p0_s = x"A2" and
                           p1_s = x"00" and
                           p2_s = x"00" and
                           p3_s = x"00" and
                           p4_s = x"00";

                when 2 =>
                    assert p0_s = x"A3" and
                           p1_s = x"A2" and
                           p2_s = x"00" and
                           p3_s = x"00" and
                           p4_s = x"00";

                when 3 =>
                    assert p0_s = x"A2" and
                           p1_s = x"A3" and
                           p2_s = x"A2" and
                           p3_s = x"00" and
                           p4_s = x"00";

                when 4 =>
                    assert p0_s = x"A0" and
                           p1_s = x"A2" and
                           p2_s = x"A3" and
                           p3_s = x"A2" and
                           p4_s = x"00";

                when 5 =>
                    assert p0_s = x"A1" and
                           p1_s = x"A0" and
                           p2_s = x"A2" and
                           p3_s = x"A3" and
                           p4_s = x"A2";

                when others =>
                    null;

            end case;

        end loop;

        en_s <= '0';

        file_close(image_file_v);

        assert pixel_count_v = 16384;

        done_s <= '1';

        wait;

    end process;

end Behavioral;