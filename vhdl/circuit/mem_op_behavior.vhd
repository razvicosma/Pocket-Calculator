--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : mem_op                                                       ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.numeric_std.all;







ARCHITECTURE TypeArchitecture OF mem_op IS

BEGIN

	process(clk)
	variable reg: std_logic_vector(3 downto 0):=(others=>'0');
	begin
	if Rst='1' then reg:=(others=>'0');
	else
		if rising_edge(clk) then
			if Ld="0000" then reg:=reg;
				else reg:=Data;
				end if;
			end if;
		end if;
	case reg is
	when "0001" => Q<="11";
	when "0010" => Q<="10";
	when "0100" => Q<="01";
	when others => Q<="00";
	end case;
	end process;

END TypeArchitecture;
