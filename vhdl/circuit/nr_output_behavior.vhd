--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : nr_output                                                    ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF nr_output IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------

      COMPONENT ssd
         PORT ( clk : IN  std_logic;
                d0  : IN  std_logic_vector( 3 DOWNTO 0 );
                d1  : IN  std_logic_vector( 3 DOWNTO 0 );
                d2  : IN  std_logic_vector( 3 DOWNTO 0 );
                d3  : IN  std_logic;
                an  : OUT std_logic_vector( 3 DOWNTO 0 );
                cat : OUT std_logic_vector( 6 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT comp_2_bin
         PORT ( comp : IN  std_logic_vector( 7 DOWNTO 0 );
                bin  : OUT std_logic_vector( 6 DOWNTO 0 );
                sign : OUT std_logic );
      END COMPONENT;

      COMPONENT binary_to_decimal_converter
         PORT ( Bin_num : IN  std_logic_vector( 6 DOWNTO 0 );
                Decimal : OUT std_logic_vector( 3 DOWNTO 0 );
                Hundred : OUT std_logic_vector( 3 DOWNTO 0 );
                Unit    : OUT std_logic_vector( 3 DOWNTO 0 ) );
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_logisimBus1 : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus2 : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus3 : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus4 : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimBus6 : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus7 : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimBus8 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimNet0 : std_logic;
   SIGNAL s_logisimNet5 : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- Here all input connections are defined                                     --
   --------------------------------------------------------------------------------
   s_logisimBus8(7 DOWNTO 0) <= comp;
   s_logisimNet5             <= clk100;

   --------------------------------------------------------------------------------
   -- Here all output connections are defined                                    --
   --------------------------------------------------------------------------------
   an  <= s_logisimBus6(3 DOWNTO 0);
   cat <= s_logisimBus7(6 DOWNTO 0);

   --------------------------------------------------------------------------------
   -- Here all normal components are defined                                     --
   --------------------------------------------------------------------------------
   ssd_1 : ssd
      PORT MAP ( an  => s_logisimBus6(3 DOWNTO 0),
                 cat => s_logisimBus7(6 DOWNTO 0),
                 clk => s_logisimNet5,
                 d0  => s_logisimBus1(3 DOWNTO 0),
                 d1  => s_logisimBus2(3 DOWNTO 0),
                 d2  => s_logisimBus3(3 DOWNTO 0),
                 d3  => s_logisimNet0 );

   comp2binn : comp_2_bin
      PORT MAP ( bin  => s_logisimBus4(6 DOWNTO 0),
                 comp => s_logisimBus8(7 DOWNTO 0),
                 sign => s_logisimNet0 );

   binary_to_decimal_converter_1 : binary_to_decimal_converter
      PORT MAP ( Bin_num => s_logisimBus4(6 DOWNTO 0),
                 Decimal => s_logisimBus2(3 DOWNTO 0),
                 Hundred => s_logisimBus3(3 DOWNTO 0),
                 Unit    => s_logisimBus1(3 DOWNTO 0) );


END platformIndependent;
