--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : adder                                                        ==
--==                                                                          ==
--==============================================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;



architecture TypeArchitecture of adder is
signal cout:std_logic_vector(7 downto 0):=(others => '0');
component adder1bit is
port (
 t1,t2,cin:in std_logic;
 suma,cout:out std_logic);
 end component;
begin
c1: adder1bit port map(add1(0),add2(0),'0',sum(0),cout(0));
c2: adder1bit port map(add1(1),add2(1),cout(0),sum(1),cout(1));
c3: adder1bit port map(add1(2),add2(2),cout(1),sum(2),cout(2));
c4: adder1bit port map(add1(3),add2(3),cout(2),sum(3),cout(3));
c5: adder1bit port map(add1(4),add2(4),cout(3),sum(4),cout(4));
c6: adder1bit port map(add1(5),add2(5),cout(4),sum(5),cout(5));
c7: adder1bit port map(add1(6),add2(6),cout(5),sum(6),cout(6));
c8: adder1bit port map(add1(7),add2(7),cout(6),sum(7),cout(7));

end TypeArchitecture;


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity adder1bit is
port (
 t1,t2,cin:in std_logic;
 suma,cout:out std_logic
 );
 end adder1bit;

 architecture TypeArchitecture of adder1bit is
begin
suma<=t1 xor t2 xor cin;
cout<=(t1 and t2) or (t1 and cin) or (t2 and cin);
end TypeArchitecture;
