--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : divider                                                      ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY divider IS
   PORT ( x : IN  std_logic_vector( 7 DOWNTO 0 );
          y : IN  std_logic_vector( 7 DOWNTO 0 );
          q : OUT std_logic_vector( 7 DOWNTO 0 );
          r : OUT std_logic_vector( 7 DOWNTO 0 ) );
END ENTITY divider;
