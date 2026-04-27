--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : debouncer                                                    ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;



ARCHITECTURE structural OF Debouncer IS
COMPONENT DELAY
 PORT (
 D,R,S,CLK: IN STD_LOGIC;
         Q: OUT STD_LOGIC
    );
END component;
COMPONENT Andgate
PORT(
A,B,C: IN std_logic;
Y: OUT std_logic
);
END component;

signal N1,N2,N3: std_logic;
BEGIN
C1: DELAY port map(BTN,R,S,CLK_100,N1);
C2: DELAY port map(N1,R,S,CLK_100,N2);
C3: DELAY port map(N2,R,S,CLK_100,N3);
C4: Andgate port map(N1,N2,N3,BTN_DB);

END structural;

LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY Delay IS
  PORT (
 D,R,S,CLK: IN std_logic;
         Q: OUT std_logic
    );
END Delay;

ARCHITECTURE TypeArchitecture OF Delay IS

BEGIN
PROCESS(CLK)
variable Qv: std_logic:='0';
begin
if rising_edge(CLK) then
if R='1'then Qv:='0';
else 
if S='1' then Qv:=D;
else
Qv:=Qv;
end if;
end if;
end if;

Q<=Qv;
end process;


END TypeArchitecture;

LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY Andgate IS
PORT(
A,B,C: IN std_logic;
Y: OUT std_logic
);
END Andgate;

ARCHITECTURE dataflow of andgate is
begin
Y <= A and B and C;
end dataflow;
