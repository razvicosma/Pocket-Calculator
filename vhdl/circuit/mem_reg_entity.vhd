--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : mem_reg                                                      ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY mem_reg IS
   PORT ( Clk  : IN  std_logic;
          Data : IN  std_logic_vector( 7 DOWNTO 0 );
          Ld   : IN  std_logic;
          Rst  : IN  std_logic;
          Q    : OUT std_logic_vector( 7 DOWNTO 0 ) );
END ENTITY mem_reg;
