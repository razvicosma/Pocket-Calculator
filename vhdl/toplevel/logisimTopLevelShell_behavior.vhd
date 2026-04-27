--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : logisimTopLevelShell                                         ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF logisimTopLevelShell IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------
      COMPONENT main
         PORT ( clk                 : IN  std_logic;
                logisimInputBubbles : IN  std_logic_vector( 4 DOWNTO 0 );
                reset               : IN  std_logic;
                sign                : IN  std_logic;
                sute                : IN  std_logic;
                unit                : IN  std_logic;
                zeci                : IN  std_logic;
                anodes              : OUT std_logic_vector( 3 DOWNTO 0 );
                cathodes            : OUT std_logic_vector( 6 DOWNTO 0 );
                finish              : OUT std_logic;
                insert              : OUT std_logic;
                remainder           : OUT std_logic_vector( 7 DOWNTO 0 );
                waiting             : OUT std_logic );
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_anodes              : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_cathodes            : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_clk                 : std_logic;
   SIGNAL s_finish              : std_logic;
   SIGNAL s_insert              : std_logic;
   SIGNAL s_logisimInputBubbles : std_logic_vector( 4 DOWNTO 0 );
   SIGNAL s_remainder           : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_reset               : std_logic;
   SIGNAL s_sign                : std_logic;
   SIGNAL s_sute                : std_logic;
   SIGNAL s_unit                : std_logic;
   SIGNAL s_waiting             : std_logic;
   SIGNAL s_zeci                : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- All signal adaptations are performed here                                  --
   --------------------------------------------------------------------------------
   finish_0                 <= s_finish;
   insert_0                 <= s_insert;
   n_anodes_0               <=  NOT s_anodes(0);
   n_anodes_1               <=  NOT s_anodes(1);
   n_anodes_2               <=  NOT s_anodes(2);
   n_anodes_3               <=  NOT s_anodes(3);
   n_cathodes_0             <=  NOT s_cathodes(0);
   n_cathodes_1             <=  NOT s_cathodes(1);
   n_cathodes_2             <=  NOT s_cathodes(2);
   n_cathodes_3             <=  NOT s_cathodes(3);
   n_cathodes_4             <=  NOT s_cathodes(4);
   n_cathodes_5             <=  NOT s_cathodes(5);
   n_cathodes_6             <=  NOT s_cathodes(6);
   remainder_0              <= s_remainder(0);
   remainder_1              <= s_remainder(1);
   remainder_2              <= s_remainder(2);
   remainder_3              <= s_remainder(3);
   remainder_4              <= s_remainder(4);
   remainder_5              <= s_remainder(5);
   remainder_6              <= s_remainder(6);
   remainder_7              <= s_remainder(7);
   s_clk                    <= clk_0;
   s_logisimInputBubbles(0) <= plus_0;
   s_logisimInputBubbles(1) <= minus_0;
   s_logisimInputBubbles(2) <= times_0;
   s_logisimInputBubbles(3) <= div_0;
   s_logisimInputBubbles(4) <= ok_0;
   s_reset                  <= reset_0;
   s_sign                   <= sign_0;
   s_sute                   <= sute_0;
   s_unit                   <= unit_0;
   s_zeci                   <= zeci_0;
   waiting_0                <= s_waiting;

   --------------------------------------------------------------------------------
   -- The toplevel component is connected here                                   --
   --------------------------------------------------------------------------------
   CIRCUIT_0 : main
      PORT MAP ( anodes              => s_anodes,
                 cathodes            => s_cathodes,
                 clk                 => s_clk,
                 finish              => s_finish,
                 insert              => s_insert,
                 logisimInputBubbles => s_logisimInputBubbles,
                 remainder           => s_remainder,
                 reset               => s_reset,
                 sign                => s_sign,
                 sute                => s_sute,
                 unit                => s_unit,
                 waiting             => s_waiting,
                 zeci                => s_zeci );
END platformIndependent;
