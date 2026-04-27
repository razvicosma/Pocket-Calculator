--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : counter                                                      ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;




ARCHITECTURE TypeArchitecture OF counter IS
signal count:std_logic_vector(3 downto 0):="0000";
BEGIN
process(rst,enable,clk)
begin
if rst='1' then
count<="0000";
else
if enable='0' then 
count<=count;
else
if rising_edge(clk) then 
if count="1001" then
count<="0000";
else
count<=count+1;
end if;
end if;
end if;
end if;
end process;
cif <= count;
END TypeArchitecture;
