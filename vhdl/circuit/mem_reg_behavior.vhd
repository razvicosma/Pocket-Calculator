--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : mem_reg                                                      ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.numeric_std.all;







ARCHITECTURE TypeArchitecture OF Mem_Reg IS

BEGIN

	process(clk)
	variable reg: std_logic_vector(7 downto 0):=(others=>'0');
	begin
	if Rst='1' then reg:=(others=>'0');
	else
		if rising_edge(clk) then
			if Ld='1' then reg:=Data;
				end if;
			end if;
		end if;
	Q<=reg;
	end process;

END TypeArchitecture;
