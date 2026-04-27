--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : mux2_1                                                       ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;







ARCHITECTURE TypeArchitecture OF mux2_1 IS

BEGIN
process(i1,i2,sel)
begin
case sel is
when '0' => o<=i1;
when others => o<=i2;

end case;
end process;

END TypeArchitecture;
