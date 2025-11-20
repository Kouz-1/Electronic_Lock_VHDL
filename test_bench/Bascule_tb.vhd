LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Bascule_tb IS 

END Bascule_tb;

ARCHITECTURE RTL OF Bascule_tb IS 

COMPONENT Bascule IS PORT(
	D : IN STD_LOGIC;
    	CLK : IN STD_LOGIC;
    	RST : IN STD_LOGIC;
    	Enable : IN STD_LOGIC;
	Q : OUT STD_LOGIC);
END COMPONENT;

SIGNAL D, CLK, RST, Enable, Q : STD_LOGIC;

BEGIN 

    U0 : Bascule PORT MAP (
        D => D,
        CLK => CLK,
        RST => RST,
        Enable => Enable,
        Q => Q);

    PROCESS
    BEGIN 
        CLK <= '1';
        WAIT FOR 10 ns;
        CLK <= '0';
        WAIT FOR 10 ns;
    END PROCESS;
       
    PROCESS
    BEGIN 
        RST <= '1';
        WAIT FOR 50 ns;
        RST <= '0';
        WAIT FOR 10 ms;
    END PROCESS;
        
    PROCESS
    BEGIN 
        Enable <= '1';
        WAIT FOR 40 ns;
        Enable <= '0';
        WAIT FOR 10 ns;
    END PROCESS;
            
    PROCESS    
    BEGIN
        D <= '1';
        WAIT FOR 10 ns;
        D <= '0';
        WAIT FOR 10 ns;
        D <= '0';
        WAIT FOR 10 ns;
        D <= '1';
        WAIT FOR 10 ns;
        D <= '1';
        WAIT FOR 10 ns;               
    END PROCESS;
END RTL;