LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Detection_tb IS 

END Detection_tb;

ARCHITECTURE RTL OF Detection_tb IS

COMPONENT Detection IS PORT(
	Data_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
	Detect : OUT STD_LOGIC);
END COMPONENT;

SIGNAL Data_in : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL Detect : STD_LOGIC;

BEGIN 

    U0 : Detection PORT MAP (
        Data_in => Data_in,
        Detect => Detect);

    PROCESS
    BEGIN
        Data_in <= "0010000000000000"; --0
        WAIT FOR 10 ns;
        Data_in <= "0000000000000001"; --1
        WAIT FOR 10 ns;
        Data_in <= "0000000000000010"; --2
        WAIT FOR 10 ns;
        Data_in <= "0000000000000100"; --3
        WAIT FOR 10 ns;
        Data_in <= "0000000000010000"; --4
        WAIT FOR 10 ns;
        Data_in <= "0000000000100000"; --5
        WAIT FOR 10 ns;
        Data_in <= "0000000001000000"; --6
        WAIT FOR 10 ns; 
        Data_in <= "0000000100000000"; --7
        WAIT FOR 10 ns;
        Data_in <= "0000001000000000"; --8
        WAIT FOR 10 ns;
        Data_in <= "0000010000000000"; --9
        WAIT FOR 10 ns;
        Data_in <= "0000000000001000"; --A
        WAIT FOR 10 ns;
        Data_in <= "0000000010000000"; --B
        WAIT FOR 10 ns;
        Data_in <= "0000100000000000"; --C
        WAIT FOR 10 ns;
        Data_in <= "1000000000000000"; --D
        WAIT FOR 10 ns;
        Data_in <= "0100000000000000"; --E
        WAIT FOR 10 ns;
        Data_in <= "0001000000000000"; --F
        WAIT FOR 10 ns;
        Data_in <= "0101010101010101"; --Cas inconnu
        WAIT FOR 20 ns;
    END PROCESS;
END RTL;