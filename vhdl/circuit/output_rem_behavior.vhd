--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : output_rem                                                   ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;







ARCHITECTURE TypeArchitecture OF output_rem IS

BEGIN
process(remainder,sel)
begin
if sel="11" and finish='1' then
output<=remainder;
else
output<=x"00";
end if;
end process;


END TypeArchitecture;
