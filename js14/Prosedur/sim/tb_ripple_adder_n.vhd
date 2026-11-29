library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_ripple_adder_n is
end tb_ripple_adder_n;

architecture Behavioral of tb_ripple_adder_n is
    constant N4  : integer := 4;
    constant N8  : integer := 8;
    constant N16 : integer := 16;

    signal a4, b4, sum4   : STD_LOGIC_VECTOR(N4-1 downto 0);
    signal a8, b8, sum8   : STD_LOGIC_VECTOR(N8-1 downto 0);
    signal a16, b16, sum16: STD_LOGIC_VECTOR(N16-1 downto 0);
    signal cin4, cin8, cin16 : STD_LOGIC := '0';
    signal cout4, cout8, cout16 : STD_LOGIC;
begin

    UUT4: entity work.ripple_adder_n
        generic map (N => N4)
        port map (a => a4, b => b4, cin => cin4, sum => sum4, cout => cout4);

    UUT8: entity work.ripple_adder_n
        generic map (N => N8)
        port map (a => a8, b => b8, cin => cin8, sum => sum8, cout => cout8);

    UUT16: entity work.ripple_adder_n
        generic map (N => N16)
        port map (a => a16, b => b16, cin => cin16, sum => sum16, cout => cout16);

    stim_proc: process
    begin
        a4 <= "0011"; b4 <= "0101"; cin4 <= '0';
        a8 <= x"1A";  b8 <= x"2B";  cin8 <= '0';
        a16 <= x"00FF"; b16 <= x"0001"; cin16 <= '0';
        wait for 20 ns;

        assert (unsigned(sum4) = unsigned(a4) + unsigned(b4))
            report "N=4 FAIL" severity error;
        assert (unsigned(sum8) = unsigned(a8) + unsigned(b8))
            report "N=8 FAIL" severity error;
        assert (unsigned(sum16) = unsigned(a16) + unsigned(b16))
            report "N=16 FAIL" severity error;

        report "Semua test selesai";
        wait;
    end process;

end Behavioral;
