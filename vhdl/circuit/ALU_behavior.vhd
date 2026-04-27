--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : ALU                                                          ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF ALU IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------

      COMPONENT subtracter
         PORT ( dif1 : IN  std_logic_vector( 7 DOWNTO 0 );
                dif2 : IN  std_logic_vector( 7 DOWNTO 0 );
                sub  : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT multiplier
         PORT ( x   : IN  std_logic_vector( 7 DOWNTO 0 );
                y   : IN  std_logic_vector( 7 DOWNTO 0 );
                rez : OUT std_logic_vector( 15 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT divider
         PORT ( x : IN  std_logic_vector( 7 DOWNTO 0 );
                y : IN  std_logic_vector( 7 DOWNTO 0 );
                q : OUT std_logic_vector( 7 DOWNTO 0 );
                r : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT xor_gate
         PORT ( a : IN  std_logic;
                b : IN  std_logic;
                c : OUT std_logic );
      END COMPONENT;

      COMPONENT adder
         PORT ( add1 : IN  std_logic_vector( 7 DOWNTO 0 );
                add2 : IN  std_logic_vector( 7 DOWNTO 0 );
                sum  : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT bin_2_comp
         PORT ( bin  : IN  std_logic_vector( 6 DOWNTO 0 );
                sign : IN  std_logic;
                comp : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT comp_2_bin
         PORT ( comp : IN  std_logic_vector( 7 DOWNTO 0 );
                bin  : OUT std_logic_vector( 6 DOWNTO 0 );
                sign : OUT std_logic );
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_logisimBus0  : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus1  : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus12 : std_logic_vector( 15 DOWNTO 0 );
   SIGNAL s_logisimBus16 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus17 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus18 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus19 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus3  : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus4  : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus5  : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus6  : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimNet10 : std_logic;
   SIGNAL s_logisimNet14 : std_logic;
   SIGNAL s_logisimNet15 : std_logic;
   SIGNAL s_logisimNet2  : std_logic;
   SIGNAL s_logisimNet7  : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- Here all input connections are defined                                     --
   --------------------------------------------------------------------------------
   s_logisimBus0(7 DOWNTO 0) <= nr1;
   s_logisimBus3(7 DOWNTO 0) <= nr2;

   --------------------------------------------------------------------------------
   -- Here all output connections are defined                                    --
   --------------------------------------------------------------------------------
   difference <= s_logisimBus16(7 DOWNTO 0);
   product    <= s_logisimBus18(7 DOWNTO 0);
   quotient   <= s_logisimBus19(7 DOWNTO 0);
   remainder  <= s_logisimBus1(7 DOWNTO 0);
   sum        <= s_logisimBus17(7 DOWNTO 0);

   --------------------------------------------------------------------------------
   -- Here all in-lined components are defined                                   --
   --------------------------------------------------------------------------------

   -- Ground
    s_logisimBus6(7)  <=  '0';


   -- Ground
    s_logisimBus5(7)  <=  '0';


   --------------------------------------------------------------------------------
   -- Here all normal components are defined                                     --
   --------------------------------------------------------------------------------
   subtracter_1 : subtracter
      PORT MAP ( dif1 => s_logisimBus0(7 DOWNTO 0),
                 dif2 => s_logisimBus3(7 DOWNTO 0),
                 sub  => s_logisimBus16(7 DOWNTO 0) );

   multiplier_1 : multiplier
      PORT MAP ( rez => s_logisimBus12(15 DOWNTO 0),
                 x   => s_logisimBus6(7 DOWNTO 0),
                 y   => s_logisimBus5(7 DOWNTO 0) );

   divider_1 : divider
      PORT MAP ( q => s_logisimBus4(7 DOWNTO 0),
                 r => s_logisimBus1(7 DOWNTO 0),
                 x => s_logisimBus6(7 DOWNTO 0),
                 y => s_logisimBus5(7 DOWNTO 0) );

   xor_gate_1 : xor_gate
      PORT MAP ( a => s_logisimNet10,
                 b => s_logisimNet7,
                 c => s_logisimNet2 );

   adder_1 : adder
      PORT MAP ( add1 => s_logisimBus0(7 DOWNTO 0),
                 add2 => s_logisimBus3(7 DOWNTO 0),
                 sum  => s_logisimBus17(7 DOWNTO 0) );

   bin_2_comp_1 : bin_2_comp
      PORT MAP ( bin  => s_logisimBus12(6 DOWNTO 0),
                 comp => s_logisimBus18(7 DOWNTO 0),
                 sign => s_logisimNet2 );

   bin_2_comp_2 : bin_2_comp
      PORT MAP ( bin  => s_logisimBus4(6 DOWNTO 0),
                 comp => s_logisimBus19(7 DOWNTO 0),
                 sign => s_logisimNet2 );

   comp_2_bin_1 : comp_2_bin
      PORT MAP ( bin  => s_logisimBus6(6 DOWNTO 0),
                 comp => s_logisimBus0(7 DOWNTO 0),
                 sign => s_logisimNet10 );

   comp_2_bin_2 : comp_2_bin
      PORT MAP ( bin  => s_logisimBus5(6 DOWNTO 0),
                 comp => s_logisimBus3(7 DOWNTO 0),
                 sign => s_logisimNet7 );


END platformIndependent;
