LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Compare_4bits_tb IS

END Compare_4bits_tb;

ARCHITECTURE RTL OF Compare_4bits_tb IS

COMPONENT Compare_4bits IS PORT(
	In_key : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	Fixed_key : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    Ega_out : OUT STD_LOGIC);
END COMPONENT;

SIGNAL In_key : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL Fixed_key : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL Ega_out : STD_LOGIC;

BEGIN 

    U0 : Compare_4bits PORT MAP (
        In_key => In_key,
        Fixed_key => Fixed_key,
        Ega_out => Ega_out);

    PROCESS
    BEGIN 
        In_key <="1100";
        Fixed_key <= "0011";
        WAIT FOR 20 ns;
        In_key <="1011";
        Fixed_key <= "1011";
         WAIT FOR 20 ns;
    END PROCESS;

END RTL;