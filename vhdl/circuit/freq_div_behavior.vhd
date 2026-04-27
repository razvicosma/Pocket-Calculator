--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : freq_div                                                     ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;





ARCHITECTURE TypeArchitecture OF freq_div IS

Component counterr
 PORT(
 CLK: IN std_logic;
 RESET: IN std_logic;
 COUT: OUT std_logic
 );
 END component;
 Component tflipflop
PORT(
T,CLK: IN std_logic;
Q: OUT std_logic
);
end component;
signal N1: std_logic;
BEGIN
C1: counterr port map(CLK_100,RESET,N1);
C2: tflipflop port map('1',N1,CLK_1);
END TypeArchitecture;


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

ENTITY counterr is
 PORT(
 CLK: IN std_logic;
 RESET: IN std_logic;
 COUT: OUT std_logic
 );
 END counterr;

 ARCHITECTURE behavioural OF counterr IS
 BEGIN
 process(CLK)
 variable COUNT: std_logic_vector(25 downto 0):=(others=>'0');
 begin
 if rising_edge(CLK) then
 if RESET='1'then 
 count:=(others=>'0');
else
	count:=count+1;
end if;
end if;
if count="10111110101111000010000000" then
COUT <= '1';
count:=(others=>'0');
else COUT <='0';
end if;
end process;
end behavioural;


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

Entity tflipflop is
PORT(
T,CLK: IN std_logic;
Q: OUT std_logic

);
end tflipflop;

ARCHITECTURE behave of tflipflop is
BEGIN
PROCESS(CLK)
variable Qv: std_logic:='0';
begin
if rising_edge(CLK) then
if T='0' then
Qv:=Qv;
else
Qv:=NOT Qv;
end if;
end if;
Q<=Qv;
end process;
end behave;
