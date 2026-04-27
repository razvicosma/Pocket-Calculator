--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : ssd                                                          ==
--==                                                                          ==
--==============================================================================

library IEEE;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;



architecture Behavioral of SSD is
signal count:std_logic_vector(15 downto 0);
signal input_decoder:std_logic_vector(3 downto 0);
begin

process(clk)
begin
if rising_edge(clk) then
count<=count+1;
end if;
end process;

process(count)
begin
case count(15 downto 14) is
when "00"=>an<="0001";
when "01"=>an<="0010";
when "10"=>an<="0100";
when others=>an<="1000";
end case;
end process;

process(count,d0,d1,d2,d3)
begin
case count(15 downto 14) is
when "00"=>input_decoder<=d0;
when "01"=>input_decoder<=d1;
when "10"=>input_decoder<=d2;
when others=>input_decoder<=d3&d3&d3&d3;
end case;
end process;

process(input_decoder)
begin
	 case input_decoder is
		when "0000" => cat<="1111110";
		when "0001" => cat<="0110000";
		when "0010" => cat<="1101101";
		when "0011" => cat<="1111001";
		when "0100" => cat<="0110011";
		when "0101" => cat<="1011011";
		when "0110" => cat<="1011111";
		when "0111" => cat<="1110000";
		when "1000" => cat<="1111111";
		when "1001" => cat<="1111011";
		when others => cat<="0000001";
		
		end case;


end process;

end Behavioral;
