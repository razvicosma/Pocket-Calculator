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
USE ieee.std_logic_unsigned.all;
USE ieee.std_logic_arith.all;







ARCHITECTURE comport OF Binary_to_decimal_converter IS

signal num_int, zeci_int: integer:=0;
signal u,z,s: integer:=0;
BEGIN

	num_int<=conv_integer(bin_num);
	s <= num_int / 100;
	zeci_int <= num_int rem 100;
	z <= zeci_int /10;
	u <= zeci_int rem 10;
	
	process(u)
	begin
		case u is
		when 0 => unit <= x"0";
		when 1 => unit <= x"1";
		when 2 => unit <= x"2";
		when 3 => unit <= x"3";
		when 4 => unit <= x"4";
		when 5 => unit <= x"5";
		when 6 => unit <= x"6";
		when 7 => unit <= x"7";
		when 8 => unit <= x"8";
		when 9 => unit <= x"9";
		when others => unit <=x"f";
		end case;
	end process;
	process(z)
	begin
		case z is
		when 0 => Decimal <= x"0";
		when 1 => Decimal <= x"1";
		when 2 => Decimal <= x"2";
		when 3 => Decimal <= x"3";
		when 4 => Decimal <= x"4";
		when 5 => Decimal <= x"5";
		when 6 => Decimal <= x"6";
		when 7 => Decimal <= x"7";
		when 8 => Decimal <= x"8";
		when 9 => Decimal <= x"9";
		when others => Decimal <=x"f";
		end case;
	end process;
	
	process(s)
	begin
		case s is
		when 0 => Hundred <= x"0";
		when 1 => Hundred <= x"1";
		when 2 => Hundred <= x"2";
		when 3 => Hundred <= x"3";
		when 4 => Hundred <= x"4";
		when 5 => Hundred <= x"5";
		when 6 => Hundred <= x"6";
		when 7 => Hundred <= x"7";
		when 8 => Hundred <= x"8";
		when 9 => Hundred <= x"9";
		when others => Hundred <=x"f";
		end case;
	end process;
		 

	
END comport;
