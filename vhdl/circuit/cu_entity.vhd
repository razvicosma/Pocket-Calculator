--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : cu                                                           ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY cu IS
   PORT ( CLk     : IN  std_logic;
          OK      : IN  std_logic;
          Reset   : IN  std_logic;
          div     : IN  std_logic;
          minus   : IN  std_logic;
          plus    : IN  std_logic;
          times   : IN  std_logic;
          Ld1     : OUT std_logic;
          Waiting : OUT std_logic;
          finish  : OUT std_logic;
          insert  : OUT std_logic;
          ld2     : OUT std_logic );
END ENTITY cu;
