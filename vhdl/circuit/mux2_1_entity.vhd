--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : mux2_1                                                       ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY mux2_1 IS
   PORT ( i1  : IN  std_logic_vector( 7 DOWNTO 0 );
          i2  : IN  std_logic_vector( 7 DOWNTO 0 );
          sel : IN  std_logic;
          o   : OUT std_logic_vector( 7 DOWNTO 0 ) );
END ENTITY mux2_1;
