--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : subtracter                                                   ==
--==                                                                          ==
--==============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;



architecture TypeArchitecture of subtracter is
signal cout:std_logic_vector(7 downto 0):=(others => '0');
component sub1bit is
port (
 t1,t2,cin:in std_logic;
 dif,cout:out std_logic);
 end component;
begin
c1: sub1bit port map(dif1(0),dif2(0),'0',sub(0),cout(0));
c2: sub1bit port map(dif1(1),dif2(1),cout(0),sub(1),cout(1));
c3: sub1bit port map(dif1(2),dif2(2),cout(1),sub(2),cout(2));
c4: sub1bit port map(dif1(3),dif2(3),cout(2),sub(3),cout(3));
c5: sub1bit port map(dif1(4),dif2(4),cout(3),sub(4),cout(4));
c6: sub1bit port map(dif1(5),dif2(5),cout(4),sub(5),cout(5));
c7: sub1bit port map(dif1(6),dif2(6),cout(5),sub(6),cout(6));
c8: sub1bit port map(dif1(7),dif2(7),cout(6),sub(7),cout(7));

end TypeArchitecture;
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity sub1bit is
port (
 t1,t2,cin:in std_logic;
 dif,cout:out std_logic
 );
 end sub1bit;

 architecture TypeArchitecture of sub1bit is
begin
dif<=t1 xor t2 xor cin;
cout<=(not(t1) and t2) or (not(t1) and cin) or (t2 and cin);
end TypeArchitecture;
