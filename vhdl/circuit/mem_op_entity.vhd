--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : mem_op                                                       ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY mem_op IS
   PORT ( Clk  : IN  std_logic;
          Data : IN  std_logic_vector( 3 DOWNTO 0 );
          Rst  : IN  std_logic;
          ld   : IN  std_logic_vector( 3 DOWNTO 0 );
          Q    : OUT std_logic_vector( 1 DOWNTO 0 ) );
END ENTITY mem_op;
