--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : freq_div2                                                    ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY freq_div2 IS
   PORT ( CLK_100 : IN  std_logic;
          RESET   : IN  std_logic;
          CLK_1   : OUT std_logic );
END ENTITY freq_div2;
