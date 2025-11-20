LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Registre_4bits IS PORT(
	    Data_in : IN STD_LOGIC_vector(3 DOWNTO 0);
    	CLK : IN STD_LOGIC;
    	RST : IN STD_LOGIC;
    	Enable : IN STD_LOGIC;
	    Data_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0));
END Registre_4bits;

ARCHITECTURE RTL OF Registre_4bits IS

COMPONENT Bascule IS PORT(
	    D : IN STD_LOGIC;
    	CLK : IN STD_LOGIC;
    	RST : IN STD_LOGIC;
    	Enable : IN STD_LOGIC;
	    Q : OUT STD_LOGIC);
END COMPONENT;

BEGIN
    U0 : Bascule PORT MAP (
        D => Data_in(0),
        CLK => CLK,
        RST => RST,
        Enable => Enable,
        Q => Data_out(0));

    U1 : Bascule PORT MAP (
        D => Data_in(1),
        CLK => CLK,
        RST => RST,
        Enable => Enable,
        Q => Data_out(1));

    U2 : Bascule PORT MAP (
        D => Data_in(2),
        CLK => CLK,
        RST => RST,
        Enable => Enable,
        Q => Data_out(2)); 
        
    U3 : Bascule PORT MAP (
    D => Data_in(3),
    CLK => CLK,
    RST => RST,
    Enable => Enable,
    Q => Data_out(3));

END RTL;