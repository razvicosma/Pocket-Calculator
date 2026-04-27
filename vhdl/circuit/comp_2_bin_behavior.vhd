--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : comp_2_bin                                                   ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;




ARCHITECTURE TypeArchitecture OF comp_2_bin IS
signal t1:std_logic_vector(6 downto 0);
component conv IS
  PORT (
  inp:in std_logic_vector(6 downto 0);
  outp:out std_logic_vector(6 downto 0)
    );
END component;
component mux IS
  PORT (
  		poz,neg:in std_logic_vector(6 downto 0);
  		sel:in std_logic;
  		nr:out std_logic_vector(6 downto 0)
    );
END component;

BEGIN
c1: conv port map(comp(6 downto 0),t1);
c2: mux port map(comp(6 downto 0),t1,comp(7),bin);
sign<=comp(7);



END TypeArchitecture;












LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

ENTITY conv IS
  PORT (
  inp:in std_logic_vector(6 downto 0);
  outp:out std_logic_vector(6 downto 0)
    );
END conv;





ARCHITECTURE TypeArchitecture OF conv IS

BEGIN
outp<=not(inp-"1");


END TypeArchitecture;












LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY mux IS
  PORT (
  		poz,neg:in std_logic_vector(6 downto 0);
  		sel:in std_logic;
  		nr:out std_logic_vector(6 downto 0)
    );
END mux;





ARCHITECTURE TypeArchitecture OF mux IS

BEGIN
process(poz,neg,sel)
begin
case sel is
when '0' => nr<=poz;
when others => nr<=neg;

end case;
end process;

END TypeArchitecture;
