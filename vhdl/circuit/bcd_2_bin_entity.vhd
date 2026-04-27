--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : bcd_2_bin                                                    ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY bcd_2_bin IS
   PORT ( bcd_in_0   : IN  std_logic_vector( 3 DOWNTO 0 );
          bcd_in_10  : IN  std_logic_vector( 3 DOWNTO 0 );
          bcd_in_100 : IN  std_logic_vector( 3 DOWNTO 0 );
          bin_out    : OUT std_logic_vector( 6 DOWNTO 0 ) );
END ENTITY bcd_2_bin;
