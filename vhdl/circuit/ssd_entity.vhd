--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : ssd                                                          ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY ssd IS
   PORT ( clk : IN  std_logic;
          d0  : IN  std_logic_vector( 3 DOWNTO 0 );
          d1  : IN  std_logic_vector( 3 DOWNTO 0 );
          d2  : IN  std_logic_vector( 3 DOWNTO 0 );
          d3  : IN  std_logic;
          an  : OUT std_logic_vector( 3 DOWNTO 0 );
          cat : OUT std_logic_vector( 6 DOWNTO 0 ) );
END ENTITY ssd;
