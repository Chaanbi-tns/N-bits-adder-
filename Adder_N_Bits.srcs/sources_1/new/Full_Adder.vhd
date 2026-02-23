library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Full_Adder is
    Port ( a    : in  STD_LOGIC;
           b    : in  STD_LOGIC;
           cin  : in  STD_LOGIC;
           sum  : out STD_LOGIC;
           cout : out STD_LOGIC);
end Full_Adder;

architecture Behavioral of Full_Adder is

    component Half_Adder
        Port ( a     : in  STD_LOGIC;
               b     : in  STD_LOGIC;
               sum   : out STD_LOGIC;
               carry : out STD_LOGIC);
    end component;

    signal sum1   : STD_LOGIC;
    signal carry1 : STD_LOGIC;
    signal carry2 : STD_LOGIC;

begin
    HA1 : Half_Adder port map (a => a,    b => b,   sum => sum1, carry => carry1);
    HA2 : Half_Adder port map (a => sum1, b => cin, sum => sum,  carry => carry2);

    cout <= carry1 OR carry2;

end Behavioral;