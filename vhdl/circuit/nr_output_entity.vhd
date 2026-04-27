--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : nr_output                                                    ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY nr_output IS
   PORT ( clk100 : IN  std_logic;
          comp   : IN  std_logic_vector( 7 DOWNTO 0 );
          an     : OUT std_logic_vector( 3 DOWNTO 0 );
          cat    : OUT std_logic_vector( 6 DOWNTO 0 ) );
END ENTITY nr_output;
