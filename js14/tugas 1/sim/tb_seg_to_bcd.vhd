library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library work;
use work.bcd7seg_pkg.all;

entity tb_seg_to_bcd is
end tb_seg_to_bcd;

architecture Behavioral of tb_seg_to_bcd is
    signal seg_in   : STD_LOGIC_VECTOR(6 downto 0);
    signal bcd_out  : unsigned(3 downto 0);
begin

    stim_proc: process
    begin
        seg_in <= "1000000"; wait for 10 ns;  -- pola 0 -> harus balik 0000
        bcd_out <= seg_to_bcd(seg_in);
        wait for 10 ns;
        assert (bcd_out = "0000") report "FAIL pola 0" severity error;

        seg_in <= "1111001"; wait for 10 ns;  -- pola 1 -> harus balik 0001
        bcd_out <= seg_to_bcd(seg_in);
        wait for 10 ns;
        assert (bcd_out = "0001") report "FAIL pola 1" severity error;

        seg_in <= "0010000"; wait for 10 ns;  -- pola 9 -> harus balik 1001
        bcd_out <= seg_to_bcd(seg_in);
        wait for 10 ns;
        assert (bcd_out = "1001") report "FAIL pola 9" severity error;

        report "Semua test seg_to_bcd selesai";
        wait;
    end process;

end Behavioral;
