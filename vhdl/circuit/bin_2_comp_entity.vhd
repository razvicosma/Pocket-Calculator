--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : bin_2_comp                                                   ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY bin_2_comp IS
   PORT ( bin  : IN  std_logic_vector( 6 DOWNTO 0 );
          sign : IN  std_logic;
          comp : OUT std_logic_vector( 7 DOWNTO 0 ) );
END ENTITY bin_2_comp;
