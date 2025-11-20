LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Serrue IS PORT(
	    Data_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    	CLK : IN STD_LOGIC;
    	RST : IN STD_LOGIC;
	    Open_serrure : OUT STD_LOGIC);
END Serrue;

ARCHITECTURE RTL OF Serrue IS

COMPONENT Codeur IS PORT(
	Data_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
	Data_s : OUT STD_LOGIC_VECTOR(3 DOWNTO 0));
END COMPONENT;

COMPONENT Detection IS PORT(
	Data_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
	Detect : OUT STD_LOGIC);
END COMPONENT;

COMPONENT Memoire IS PORT(
	Data_s : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    CLK : IN STD_LOGIC;
    RST : IN STD_LOGIC;
    Detect : IN STD_LOGIC;
	Code_sig : OUT STD_LOGIC_VECTOR(15 DOWNTO 0));
END COMPONENT;

COMPONENT Compare_16bits IS PORT(
	In_keyG : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    Ega_outG : OUT STD_LOGIC);
END COMPONENT;

SIGNAL Detect : STD_LOGIC;
SIGNAL Data_outCodeur : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL Data_outMemoire : STD_LOGIC_VECTOR(15 DOWNTO 0);

BEGIN
   C : Codeur PORT MAP(
            Data_in => Data_in,
            Data_s => Data_outCodeur);
   D : Detection PORT MAP(
            Data_in => Data_in,
            Detect => Detect);
   M : Memoire PORT MAP(
            Data_s => Data_outCodeur,
            CLK  => CLK ,
            RST => RST,
            Detect => Detect,
            Code_sig  => Data_outMemoire);
   Cm : Compare_16bits PORT MAP(
            In_keyG => Data_outMemoire,
            Ega_outG => Open_serrure);
END RTL;