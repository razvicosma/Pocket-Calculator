--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : mux4_1                                                       ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY mux4_1 IS
   PORT ( clk : IN  std_logic;
          i1  : IN  std_logic_vector( 7 DOWNTO 0 );
          i2  : IN  std_logic_vector( 7 DOWNTO 0 );
          i3  : IN  std_logic_vector( 7 DOWNTO 0 );
          i4  : IN  std_logic_vector( 7 DOWNTO 0 );
          sel : IN  std_logic_vector( 1 DOWNTO 0 );
          o   : OUT std_logic_vector( 7 DOWNTO 0 ) );
END ENTITY mux4_1;
