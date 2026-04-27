--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : dff                                                          ==
--==                                                                          ==
--==============================================================================

Library IEEE;
USE IEEE.Std_logic_1164.all;


architecture TypeArchitecture of dff is  
begin  
 process(Clk)
 begin 
    if(rising_edge(Clk)) then
   Q <= D; 
    end if;       
 end process;  
end TypeArchitecture;
