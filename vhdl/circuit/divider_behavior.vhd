--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : divider                                                      ==
--==                                                                          ==
--==============================================================================

LIBRARY ieee;
USE ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;



ARCHITECTURE TypeArchitecture OF divider IS
BEGIN
process(x,y)
variable cx,cy,cq:std_logic_vector(7 downto 0);
variable cr:std_logic_vector(15 downto 0);
begin
cx:=x;
cy:=y;
cq:=x"00";
cr:=x"00"&cx;
cr:=cr(14 downto 0)&'0';
cr(15 downto 8):=cr(15 downto 8)-cy;
f1: for i in 0 to 6 loop
if cr(15)='1' then
cq:=cq(6 downto 0)&'0';
cr:=cr(14 downto 0)&'0';
cr(15 downto 8):=cr(15 downto 8)+cy;
else
cq:=cq(6 downto 0)&'0';
cq:=cq+"00000010";
cr:=cr(14 downto 0)&'0';
cr(15 downto 8):=cr(15 downto 8)-cy;
end if;
end loop f1;
if cr(15)='1' then
cr(15 downto 8):=cr(15 downto 8)+cy;
else
cq:=cq+"00000001";
end if;
q<=cq;
r<=cr(15 downto 8);
end process;

END TypeArchitecture;
