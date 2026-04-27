--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : main                                                         ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY main IS
   PORT ( clk                 : IN  std_logic;
          logisimInputBubbles : IN  std_logic_vector( 4 DOWNTO 0 );
          reset               : IN  std_logic;
          sign                : IN  std_logic;
          sute                : IN  std_logic;
          unit                : IN  std_logic;
          zeci                : IN  std_logic;
          anodes              : OUT std_logic_vector( 3 DOWNTO 0 );
          cathodes            : OUT std_logic_vector( 6 DOWNTO 0 );
          finish              : OUT std_logic;
          insert              : OUT std_logic;
          remainder           : OUT std_logic_vector( 7 DOWNTO 0 );
          waiting             : OUT std_logic );
END ENTITY main;
