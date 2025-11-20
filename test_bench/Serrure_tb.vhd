LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Serrue_tb IS 

END Serrue_tb;

ARCHITECTURE RTL OF Serrue_tb IS

COMPONENT Serrue IS PORT(
	    Data_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    	CLK : IN STD_LOGIC;
    	RST : IN STD_LOGIC;
	    Open_serrure : OUT STD_LOGIC);
END COMPONENT;

SIGNAL CLK : STD_LOGIC;
SIGNAL RST : STD_LOGIC;
SIGNAL Data_in : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL Open_serrure : STD_LOGIC;

BEGIN
    T : Serrue PORT MAP(         
            CLK => CLK,
            RST => RST,
            Data_in => Data_in,
            Open_serrure => Open_serrure);               
                    
    PROCESS
    BEGIN
        CLK <= '1';
        WAIT FOR 10 ns;
        CLK <= '0';
        WAIT FOR 10 ns;
    END PROCESS ;
    
    PROCESS 
    BEGIN
        RST <= '1';
        WAIT FOR 100 ms; 
    END PROCESS ;

    PROCESS    
    BEGIN
        Data_in <= "0000000000000001";
        WAIT FOR 20 ns;
        Data_in <= "0000000000000010";
        WAIT FOR 20 ns;
        Data_in <= "0000000000000100";
        WAIT FOR 20 ns;
        Data_in <= "0000000000010000";
        WAIT FOR 20 ns;
        Data_in <= "0000000000000001";
        WAIT FOR 20 ns;
        Data_in <= "0000000000000010";
        WAIT FOR 20 ns;
        Data_in <= "0000000000000100";
        WAIT FOR 20 ns;
        Data_in <= "0000001000000000";
        WAIT FOR 20 ns;   
        Data_in <= "0000000000000001";
        WAIT FOR 20 ns;
        Data_in <= "0000000000000010";
        WAIT FOR 20 ns;
        Data_in <= "0000000000000100";
        WAIT FOR 20 ns;
        Data_in <= "0000000000010000"; 
        WAIT FOR 20 ns;
        Data_in <= "0000000000000001";
        WAIT FOR 20 ns;
        Data_in <= "0000000000000010";
        WAIT FOR 20 ns;
        Data_in <= "0000000000000100";
        WAIT FOR 20 ns;
        Data_in <= "0000000000010000";   
    END PROCESS ;

        
    
        
    END RTL;