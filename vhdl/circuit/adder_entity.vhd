--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : adder                                                        ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY adder IS
   PORT ( add1 : IN  std_logic_vector( 7 DOWNTO 0 );
          add2 : IN  std_logic_vector( 7 DOWNTO 0 );
          sum  : OUT std_logic_vector( 7 DOWNTO 0 ) );
END ENTITY adder;
