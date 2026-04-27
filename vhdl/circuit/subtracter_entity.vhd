--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : subtracter                                                   ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY subtracter IS
   PORT ( dif1 : IN  std_logic_vector( 7 DOWNTO 0 );
          dif2 : IN  std_logic_vector( 7 DOWNTO 0 );
          sub  : OUT std_logic_vector( 7 DOWNTO 0 ) );
END ENTITY subtracter;
