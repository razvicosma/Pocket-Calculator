--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : mux4_1                                                       ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;







ARCHITECTURE TypeArchitecture OF mux4_1 IS

BEGIN
process(clk)
begin
if rising_edge(clk) then
case sel is
when "00" => o<=i1;
when "01" => o<=i2;
when "10" => o<=i3;
when others => o<=i4;
end case;
end if;
end process;

END TypeArchitecture;
