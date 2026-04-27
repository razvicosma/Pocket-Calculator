--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : nr_input                                                     ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF nr_input IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------

      COMPONENT bin_2_comp
         PORT ( bin  : IN  std_logic_vector( 6 DOWNTO 0 );
                sign : IN  std_logic;
                comp : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT counter
         PORT ( clk    : IN  std_logic;
                enable : IN  std_logic;
                rst    : IN  std_logic;
                cif    : OUT std_logic_vector( 3 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT bcd_2_bin
         PORT ( bcd_in_0   : IN  std_logic_vector( 3 DOWNTO 0 );
                bcd_in_10  : IN  std_logic_vector( 3 DOWNTO 0 );
                bcd_in_100 : IN  std_logic_vector( 3 DOWNTO 0 );
                bin_out    : OUT std_logic_vector( 6 DOWNTO 0 ) );
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_logisimBus3  : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimBus4  : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus5  : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus6  : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus7  : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimNet0  : std_logic;
   SIGNAL s_logisimNet1  : std_logic;
   SIGNAL s_logisimNet10 : std_logic;
   SIGNAL s_logisimNet2  : std_logic;
   SIGNAL s_logisimNet8  : std_logic;
   SIGNAL s_logisimNet9  : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- Here all input connections are defined                                     --
   --------------------------------------------------------------------------------
   s_logisimNet0  <= sign;
   s_logisimNet1  <= clk1;
   s_logisimNet10 <= unit;
   s_logisimNet2  <= rst;
   s_logisimNet8  <= sute;
   s_logisimNet9  <= zeci;

   --------------------------------------------------------------------------------
   -- Here all output connections are defined                                    --
   --------------------------------------------------------------------------------
   comp <= s_logisimBus7(7 DOWNTO 0);

   --------------------------------------------------------------------------------
   -- Here all normal components are defined                                     --
   --------------------------------------------------------------------------------
   binn2comp : bin_2_comp
      PORT MAP ( bin  => s_logisimBus3(6 DOWNTO 0),
                 comp => s_logisimBus7(7 DOWNTO 0),
                 sign => s_logisimNet0 );

   counter_1 : counter
      PORT MAP ( cif    => s_logisimBus4(3 DOWNTO 0),
                 clk    => s_logisimNet1,
                 enable => s_logisimNet8,
                 rst    => s_logisimNet2 );

   counter_2 : counter
      PORT MAP ( cif    => s_logisimBus5(3 DOWNTO 0),
                 clk    => s_logisimNet1,
                 enable => s_logisimNet9,
                 rst    => s_logisimNet2 );

   counter_3 : counter
      PORT MAP ( cif    => s_logisimBus6(3 DOWNTO 0),
                 clk    => s_logisimNet1,
                 enable => s_logisimNet10,
                 rst    => s_logisimNet2 );

   bcd_2_bin_1 : bcd_2_bin
      PORT MAP ( bcd_in_0   => s_logisimBus6(3 DOWNTO 0),
                 bcd_in_10  => s_logisimBus5(3 DOWNTO 0),
                 bcd_in_100 => s_logisimBus4(3 DOWNTO 0),
                 bin_out    => s_logisimBus3(6 DOWNTO 0) );


END platformIndependent;
