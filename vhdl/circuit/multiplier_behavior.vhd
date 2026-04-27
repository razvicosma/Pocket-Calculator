--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : multiplier                                                   ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;



ARCHITECTURE TypeArchitecture OF multiplier IS

BEGIN
process(x,y)
variable vrez: std_logic_vector(15 downto 0):=(others=>'0');
begin
f1: for i in 0 to 126  loop
if i < to_integer(unsigned(x)) then
vrez:=vrez+y;
end if;
end loop f1;
rez<=vrez;
vrez:=x"0000";
end process;
END TypeArchitecture;
