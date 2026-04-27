--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : bcd_2_bin                                                    ==
--==                                                                          ==
--==============================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;



architecture Behavioral of bcd_2_bin is
signal t1:std_logic_vector(10 downto 0);
begin

t1 <= (bcd_in_0 * "01") + (bcd_in_10 * "1010") + (bcd_in_100 * "1100100");
bin_out<=t1(6 downto 0);
end Behavioral;
