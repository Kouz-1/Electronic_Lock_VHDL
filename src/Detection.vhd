LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Detection IS PORT(
	Data_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
	Detect : OUT STD_LOGIC);
END Detection;

ARCHITECTURE RTL OF Detection IS
BEGIN
	PROCESS(Data_in)
	BEGIN
		CASE Data_in IS
			WHEN "0010000000000000" => Detect <= '1'; --0
			WHEN "0000000000000001" => Detect <= '1'; --1
			WHEN "0000000000000010" => Detect <= '1'; --2
			WHEN "0000000000000100" => Detect <= '1'; --3
			WHEN "0000000000010000" => Detect <= '1'; --4
			WHEN "0000000000100000" => Detect <= '1'; --5
			WHEN "0000000001000000" => Detect <= '1'; --6
			WHEN "0000000100000000" => Detect <= '1'; --7
			WHEN "0000001000000000" => Detect <= '1'; --8
			WHEN "0000010000000000" => Detect <= '1'; --9
			WHEN "0000000000001000" => Detect <= '1'; --A
			WHEN "0000000010000000" => Detect <= '1'; --B
			WHEN "0000100000000000" => Detect <= '1'; --C
			WHEN "1000000000000000" => Detect <= '1'; --D
			WHEN "0100000000000000" => Detect <= '1'; --E
			WHEN "0001000000000000" => Detect <= '1'; --F
			WHEN OTHERS => Detect <= '0';
		END CASE;
	END PROCESS;
END RTL;
