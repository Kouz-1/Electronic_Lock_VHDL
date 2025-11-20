LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Compare_16bits IS PORT(
	In_keyG : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    Ega_outG : OUT STD_LOGIC);
END Compare_16bits;

ARCHITECTURE RTL OF Compare_16bits IS

COMPONENT Compare_4bits IS PORT(
	In_key : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	Fixed_key : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    Ega_out : OUT STD_LOGIC);
END COMPONENT;

SIGNAL Ega1,Ega2,Ega3,Ega4 : STD_LOGIC;

BEGIN

    C1 : Compare_4bits PORT MAP(
        In_key =>In_keyG(15 DOWNTO 12),
        Fixed_key => "0001",
        Ega_out => Ega1);

    C2 : Compare_4bits PORT MAP(
        In_key =>In_keyG(11 DOWNTO 8),
        Fixed_key => "0010",
        Ega_out => Ega2);

    C3 : Compare_4bits PORT MAP(
        In_key =>In_keyG(7 DOWNTO 4),
        Fixed_key => "0011",
        Ega_out => Ega3);

    C4 : Compare_4bits PORT MAP(
        In_key =>In_keyG(3 DOWNTO 0),
        Fixed_key => "0100",
        Ega_out => Ega4);

    Ega_outG <= Ega1 AND Ega2 AND Ega3 AND Ega4;

END RTL;