LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Memoire IS PORT(
	Data_s : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    CLK : IN STD_LOGIC;
    RST : IN STD_LOGIC;
    Detect : IN STD_LOGIC;
	Code_sig : OUT STD_LOGIC_VECTOR(15 DOWNTO 0));
END Memoire;

ARCHITECTURE RTL OF Memoire IS

COMPONENT Registre_4bits IS PORT(
    Data_in : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    CLK : IN STD_LOGIC;
    RST : IN STD_LOGIC;
    Enable : IN STD_LOGIC;
    Data_out : OUT STD_LOGIC_VECTOR(3 DOWNTO 0));
END COMPONENT;

SIGNAL sig_1 : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL sig_2 : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL sig_3 : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL sig_4 : STD_LOGIC_VECTOR(3 DOWNTO 0);

BEGIN 

    R1 : Registre_4bits PORT MAP (
        Data_in => Data_s,
        CLK => CLK,
        RST => RST,
        Enable => Detect,
        Data_out => sig_1);

    R2 : Registre_4bits PORT MAP (
        Data_in => Data_s,
        CLK => CLK,
        RST => RST,
        Enable => Detect,
        Data_out => sig_2);

    R3 : Registre_4bits PORT MAP (
        Data_in => Data_s,
        CLK => CLK,
        RST => RST,
        Enable => Detect,
        Data_out => sig_3);

    R4 : Registre_4bits PORT MAP (
        Data_in => Data_s,
        CLK => CLK,
        RST => RST,
        Enable => Detect,
        Data_out => sig_4);

    Code_sig(15 DOWNTO 12) <= sig_4;
    Code_sig(11 DOWNTO 8) <= sig_3;
    Code_sig(7 DOWNTO 4) <= sig_2;
    Code_sig(3 DOWNTO 0) <= sig_1;

END RTL;


