library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_Adder is
-- testbench has no ports
end TB_Adder;

architecture Behavioral of TB_Adder is

    component Adder_Nbit
        Generic ( N : integer := 4);
        Port ( a    : in  STD_LOGIC_VECTOR(3 downto 0);
               b    : in  STD_LOGIC_VECTOR(3 downto 0);
               cin  : in  STD_LOGIC;
               sum  : out STD_LOGIC_VECTOR(3 downto 0);
               cout : out STD_LOGIC);
    end component;

    signal a    : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal b    : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal cin  : STD_LOGIC := '0';
    signal sum  : STD_LOGIC_VECTOR(3 downto 0);
    signal cout : STD_LOGIC;

begin
    -- connect testbench to your adder
    UUT : Adder_Nbit port map (
        a    => a,
        b    => b,
        cin  => cin,
        sum  => sum,
        cout => cout
    );

    -- apply test inputs
    process
    begin
        -- test 1: 3 + 4 = 7
        a <= "0011"; b <= "0100"; cin <= '0';
        wait for 100 ns;

        -- test 2: 7 + 8 = 15
        a <= "0111"; b <= "1000"; cin <= '0';
        wait for 100 ns;

        -- test 3: 15 + 1 = 16 (overflow, cout=1)
        a <= "1111"; b <= "0001"; cin <= '0';
        wait for 100 ns;

        -- test 4: with carry in
        a <= "0001"; b <= "0001"; cin <= '1';
        wait for 100 ns;

        wait; -- stop simulation
    end process;

end Behavioral;