LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Compare_4bits IS PORT(
	In_key : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	Fixed_key : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    Ega_out : OUT STD_LOGIC);
END Compare_4bits;

ARCHITECTURE RTL OF Compare_4bits IS
BEGIN
    Ega_out <= '1' WHEN (In_key=Fixed_key) ELSE
               '0';
END RTL;