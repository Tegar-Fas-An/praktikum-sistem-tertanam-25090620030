library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library work;
use work.bcd7seg_pkg.all;

entity seven_seg_driver is
    Generic (
        DIGITS  : integer := 4;
        CLK_DIV : integer := 100_000
    );
    Port (
        clk  : in  STD_LOGIC;
        data : in  STD_LOGIC_VECTOR(4*DIGITS-1 downto 0);
        seg  : out STD_LOGIC_VECTOR(6 downto 0);
        dp   : out STD_LOGIC;
        an   : out STD_LOGIC_VECTOR(DIGITS-1 downto 0)
    );
end seven_seg_driver;

architecture Behavioral of seven_seg_driver is
    signal tick_cnt : integer range 0 to CLK_DIV-1 := 0;
    signal idx      : integer range 0 to DIGITS-1 := 0;
    signal digit    : unsigned(3 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if tick_cnt = CLK_DIV-1 then
                tick_cnt <= 0;
                if idx = DIGITS-1 then
                    idx <= 0;
                else
                    idx <= idx + 1;
                end if;
            else
                tick_cnt <= tick_cnt + 1;
            end if;
        end if;
    end process;

    digit <= unsigned(data(4*idx+3 downto 4*idx));
    seg   <= bcd_to_seg(digit);
    dp    <= '1';

    process(idx)
    begin
        an <= (others => '1');
        an(idx) <= '0';
    end process;
end Behavioral;
