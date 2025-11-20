LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Bascule IS PORT(
	D : IN STD_LOGIC;
    	CLK : IN STD_LOGIC;
    	RST : IN STD_LOGIC;
    	Enable : IN STD_LOGIC;
	Q : OUT STD_LOGIC);
END Bascule;

ARCHITECTURE RTL OF Bascule IS
BEGIN
    PROCESS(CLK,RST)
    BEGIN
        IF (RST = '0') THEN
            Q <= '0';
        ELSIF (CLK'EVENT AND CLK = '1') THEN
            IF (Enable = '1') THEN
                Q <= D;
            ELSE
                Q <= '0';
            END IF;
        END IF;
    END PROCESS;
END RTL;