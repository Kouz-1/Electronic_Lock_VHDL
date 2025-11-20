LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Memoire_tb IS 

END Memoire_tb;

ARCHITECTURE RTL OF Memoire_tb IS 

COMPONENT Memoire IS PORT(
	Data_s : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    CLK : IN STD_LOGIC;
    RST : IN STD_LOGIC;
    Detect : IN STD_LOGIC;
	Code_sig : OUT STD_LOGIC_VECTOR(15 DOWNTO 0));
END COMPONENT;

SIGNAL Data_s : STD_LOGIC_vector(3 DOWNTO 0);
SIGNAL CLK : STD_LOGIC;
SIGNAL RST : STD_LOGIC;
SIGNAL Detect : STD_LOGIC;
SIGNAL Code_sig : STD_LOGIC_VECTOR(15 DOWNTO 0);

BEGIN 

    U0 : Memoire PORT MAP (
        Data_s => Data_s,
        CLK => CLK,
        RST => RST,
        Detect => Detect,
        Code_sig => Code_sig);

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
        Detect <= '1';
        WAIT FOR 40 ns;
        Detect <= '0';
        WAIT FOR 10 ns;
    END PROCESS;
            
    PROCESS    
    BEGIN
        Data_s <= "1110";
        WAIT FOR 10 ns;
        Data_s <= "1011";
        WAIT FOR 10 ns;
        Data_s <= "0010";
        WAIT FOR 10 ns;
        Data_s <= "1100";
        WAIT FOR 10 ns;
        Data_s <= "0001";
        WAIT FOR 10 ns;               
    END PROCESS;

END RTL;