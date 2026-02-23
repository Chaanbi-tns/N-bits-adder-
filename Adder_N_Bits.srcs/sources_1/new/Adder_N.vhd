library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Adder_Nbit is
    Generic ( N : integer := 4);
    Port ( a    : in  STD_LOGIC_VECTOR(N-1 downto 0);
           b    : in  STD_LOGIC_VECTOR(N-1 downto 0);
           cin  : in  STD_LOGIC;
           sum  : out STD_LOGIC_VECTOR(N-1 downto 0);
           cout : out STD_LOGIC);
end Adder_Nbit;

architecture Behavioral of Adder_Nbit is

    component Full_Adder
        Port ( a    : in  STD_LOGIC;
               b    : in  STD_LOGIC;
               cin  : in  STD_LOGIC;
               sum  : out STD_LOGIC;
               cout : out STD_LOGIC);
    end component;

    signal carry : STD_LOGIC_VECTOR(N downto 0);

begin
    carry(0) <= cin;

    GEN : for i in 0 to N-1 generate
        FA : Full_Adder port map (
            a    => a(i),
            b    => b(i),
            cin  => carry(i),
            sum  => sum(i),
            cout => carry(i+1)
        );
    end generate;

    cout <= carry(N);

end Behavioral;