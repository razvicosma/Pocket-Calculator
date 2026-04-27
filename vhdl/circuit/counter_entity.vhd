--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : counter                                                      ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY counter IS
   PORT ( clk    : IN  std_logic;
          enable : IN  std_logic;
          rst    : IN  std_logic;
          cif    : OUT std_logic_vector( 3 DOWNTO 0 ) );
END ENTITY counter;
