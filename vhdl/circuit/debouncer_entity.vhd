--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : debouncer                                                    ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY debouncer IS
   PORT ( BTN     : IN  std_logic;
          CLK_100 : IN  std_logic;
          R       : IN  std_logic;
          S       : IN  std_logic;
          BTN_DB  : OUT std_logic );
END ENTITY debouncer;
