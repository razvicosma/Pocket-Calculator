--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : nr_input                                                     ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY nr_input IS
   PORT ( clk1 : IN  std_logic;
          rst  : IN  std_logic;
          sign : IN  std_logic;
          sute : IN  std_logic;
          unit : IN  std_logic;
          zeci : IN  std_logic;
          comp : OUT std_logic_vector( 7 DOWNTO 0 ) );
END ENTITY nr_input;
