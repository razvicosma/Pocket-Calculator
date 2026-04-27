--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : output_rem                                                   ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY output_rem IS
   PORT ( finish    : IN  std_logic;
          remainder : IN  std_logic_vector( 7 DOWNTO 0 );
          sel       : IN  std_logic_vector( 1 DOWNTO 0 );
          output    : OUT std_logic_vector( 7 DOWNTO 0 ) );
END ENTITY output_rem;
