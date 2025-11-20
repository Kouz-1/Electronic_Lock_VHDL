LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Compare_16bits_tb IS

END Compare_16bits_tb;

ARCHITECTURE RTL OF Compare_16bits_tb IS

COMPONENT Compare_16bits IS PORT(
	In_keyG : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    Ega_outG : OUT STD_LOGIC);
END COMPONENT;

SIGNAL In_keyG : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL Ega_outG : STD_LOGIC;

BEGIN
    U0 : Compare_16bits PORT MAP(
            In_keyG => In_keyG,
            Ega_outG => Ega_outG);
    PROCESS
        BEGIN
            In_keyG <= "0001001000110100";
            WAIT FOR 20 ns;
            In_keyG <= "1111000011110000";
            WAIT FOR 20 ns;
            In_keyG <= "0001001000110100";
            WAIT FOR 20 ns;
    END PROCESS;
END RTL;