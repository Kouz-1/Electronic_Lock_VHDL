LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Registre_4bits_tb IS 

END Registre_4bits_tb;

ARCHITECTURE RTL OF Registre_4bits_tb IS 

COMPONENT  Registre_4bits IS PORT(
	Data_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    	CLK : IN STD_LOGIC;
    	RST : IN STD_LOGIC;
    	Enable : IN STD_LOGIC;
	Data_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0));
END COMPONENT;

SIGNAL CLK, RST, Enable : STD_LOGIC;
SIGNAL Data_in : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL Data_out : STD_LOGIC_VECTOR(3 DOWNTO 0);

BEGIN 

    U0 : Registre_4bits PORT MAP (
        Data_in => Data_in,
        CLK => CLK,
        RST => RST,
        Enable => Enable,
        Data_out => Data_out);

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
        Data_in <= "1110";
        WAIT FOR 10 ns;
        Data_in <= "1011";
        WAIT FOR 10 ns;
        Data_in <= "0010";
        WAIT FOR 10 ns;
        Data_in <= "1100";
        WAIT FOR 10 ns;
        Data_in <= "0001";
        WAIT FOR 10 ns;               
    END PROCESS;

END RTL;