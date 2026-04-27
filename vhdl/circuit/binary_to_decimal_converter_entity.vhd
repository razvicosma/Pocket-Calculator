--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : binary_to_decimal_converter                                  ==
--==                                                                          ==
--==============================================================================


LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;


ENTITY binary_to_decimal_converter IS
   PORT ( Bin_num : IN  std_logic_vector( 6 DOWNTO 0 );
          Decimal : OUT std_logic_vector( 3 DOWNTO 0 );
          Hundred : OUT std_logic_vector( 3 DOWNTO 0 );
          Unit    : OUT std_logic_vector( 3 DOWNTO 0 ) );
END ENTITY binary_to_decimal_converter;
