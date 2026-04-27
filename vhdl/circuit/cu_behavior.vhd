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







ARCHITECTURE TypeArchitecture OF CU IS

type Stare_T is (Idle,NR1,Nr2,Final);
Signal Stare,NxStare: Stare_T:=Idle;
BEGIN
	

	process(clk,reset)
	begin
		If reset='1' then Stare<=idle;
		else
			if rising_edge(clk) then
				Stare<=NxStare;
			end if;
		end if;
	end process;
	

	process(Stare,Ok)
	begin
	Waiting<='0';finish<='0';insert<='0';LD1<='0';ld2<='0';
		case Stare is
			when Idle => 	Waiting<='1';
						if Ok='1' then NxStare<=NR1;
						else NxStare<=Idle;
						end if;
			when NR1 =>    insert<='1';
					if plus='0' and minus='0' and times='0' and div='0' then Nxstare<=NR1;
					else LD1<='1';Nxstare<=NR2;
					end if;
			when NR2 => insert<='1';
					if Ok='0' then Nxstare<=NR2;
					else LD2<='1';Nxstare<=final;
					end if;
			when Final =>Finish<='1';
					if plus='0' and minus='0' and times='0' and div='0' then  Nxstare<=final;
					else Finish<='1';LD1<='1';Nxstare<=nr2;
					end if;
			end case;
		end process;		
					

END TypeArchitecture;
