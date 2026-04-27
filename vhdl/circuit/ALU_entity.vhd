--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : ALU                                                          ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY ALU IS
   PORT ( nr1        : IN  std_logic_vector( 7 DOWNTO 0 );
          nr2        : IN  std_logic_vector( 7 DOWNTO 0 );
          difference : OUT std_logic_vector( 7 DOWNTO 0 );
          product    : OUT std_logic_vector( 7 DOWNTO 0 );
          quotient   : OUT std_logic_vector( 7 DOWNTO 0 );
          remainder  : OUT std_logic_vector( 7 DOWNTO 0 );
          sum        : OUT std_logic_vector( 7 DOWNTO 0 ) );
END ENTITY ALU;
