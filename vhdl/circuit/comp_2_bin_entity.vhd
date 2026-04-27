--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : comp_2_bin                                                   ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY comp_2_bin IS
   PORT ( comp : IN  std_logic_vector( 7 DOWNTO 0 );
          bin  : OUT std_logic_vector( 6 DOWNTO 0 );
          sign : OUT std_logic );
END ENTITY comp_2_bin;
