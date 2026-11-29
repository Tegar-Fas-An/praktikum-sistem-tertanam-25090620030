library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_seven_seg_driver is
end tb_seven_seg_driver;

architecture Behavioral of tb_seven_seg_driver is
    constant DIGITS  : integer := 4;
    constant CLK_DIV : integer := 10;

    signal clk  : STD_LOGIC := '0';
    signal data : STD_LOGIC_VECTOR(4*DIGITS-1 downto 0) := x"1234";
    signal seg  : STD_LOGIC_VECTOR(6 downto 0);
    signal dp   : STD_LOGIC;
    signal an   : STD_LOGIC_VECTOR(DIGITS-1 downto 0);
begin

    UUT: entity work.seven_seg_driver
        generic map (DIGITS => DIGITS, CLK_DIV => CLK_DIV)
        port map (clk => clk, data => data, seg => seg, dp => dp, an => an);

    clk_proc: process
    begin
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end process;

    stim_proc: process
    begin
        wait for 500 ns;
        report "Simulasi selesai, cek waveform seg/an terhadap data";
        wait;
    end process;

end Behavioral;
