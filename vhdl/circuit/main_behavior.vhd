--==============================================================================
--== Logisim-evolution goes FPGA automatic generated VHDL code                ==
--== https://github.com/logisim-evolution/                                    ==
--==                                                                          ==
--==                                                                          ==
--== Project   : proiect2                                                     ==
--== Component : main                                                         ==
--==                                                                          ==
--==============================================================================

ARCHITECTURE platformIndependent OF main IS 

   -----------------------------------------------------------------------------
   -- Here all used components are defined                                    --
   -----------------------------------------------------------------------------

      COMPONENT mem_reg
         PORT ( Clk  : IN  std_logic;
                Data : IN  std_logic_vector( 7 DOWNTO 0 );
                Ld   : IN  std_logic;
                Rst  : IN  std_logic;
                Q    : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT cu
         PORT ( CLk     : IN  std_logic;
                OK      : IN  std_logic;
                Reset   : IN  std_logic;
                div     : IN  std_logic;
                minus   : IN  std_logic;
                plus    : IN  std_logic;
                times   : IN  std_logic;
                Ld1     : OUT std_logic;
                Waiting : OUT std_logic;
                finish  : OUT std_logic;
                insert  : OUT std_logic;
                ld2     : OUT std_logic );
      END COMPONENT;

      COMPONENT or_gate
         PORT ( i1 : IN  std_logic;
                i2 : IN  std_logic;
                o  : OUT std_logic );
      END COMPONENT;

      COMPONENT mux4_1
         PORT ( clk : IN  std_logic;
                i1  : IN  std_logic_vector( 7 DOWNTO 0 );
                i2  : IN  std_logic_vector( 7 DOWNTO 0 );
                i3  : IN  std_logic_vector( 7 DOWNTO 0 );
                i4  : IN  std_logic_vector( 7 DOWNTO 0 );
                sel : IN  std_logic_vector( 1 DOWNTO 0 );
                o   : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT output_rem
         PORT ( finish    : IN  std_logic;
                remainder : IN  std_logic_vector( 7 DOWNTO 0 );
                sel       : IN  std_logic_vector( 1 DOWNTO 0 );
                output    : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT mux2_1
         PORT ( i1  : IN  std_logic_vector( 7 DOWNTO 0 );
                i2  : IN  std_logic_vector( 7 DOWNTO 0 );
                sel : IN  std_logic;
                o   : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT dff
         PORT ( Clk : IN  std_logic;
                D   : IN  std_logic;
                Q   : OUT std_logic );
      END COMPONENT;

      COMPONENT freq_div
         PORT ( CLK_100 : IN  std_logic;
                RESET   : IN  std_logic;
                CLK_1   : OUT std_logic );
      END COMPONENT;

      COMPONENT mem_op
         PORT ( Clk  : IN  std_logic;
                Data : IN  std_logic_vector( 3 DOWNTO 0 );
                Rst  : IN  std_logic;
                ld   : IN  std_logic_vector( 3 DOWNTO 0 );
                Q    : OUT std_logic_vector( 1 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT debouncer
         PORT ( BTN     : IN  std_logic;
                CLK_100 : IN  std_logic;
                R       : IN  std_logic;
                S       : IN  std_logic;
                BTN_DB  : OUT std_logic );
      END COMPONENT;

      COMPONENT freq_div2
         PORT ( CLK_100 : IN  std_logic;
                RESET   : IN  std_logic;
                CLK_1   : OUT std_logic );
      END COMPONENT;

      COMPONENT ALU
         PORT ( nr1        : IN  std_logic_vector( 7 DOWNTO 0 );
                nr2        : IN  std_logic_vector( 7 DOWNTO 0 );
                difference : OUT std_logic_vector( 7 DOWNTO 0 );
                product    : OUT std_logic_vector( 7 DOWNTO 0 );
                quotient   : OUT std_logic_vector( 7 DOWNTO 0 );
                remainder  : OUT std_logic_vector( 7 DOWNTO 0 );
                sum        : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT nr_output
         PORT ( clk100 : IN  std_logic;
                comp   : IN  std_logic_vector( 7 DOWNTO 0 );
                an     : OUT std_logic_vector( 3 DOWNTO 0 );
                cat    : OUT std_logic_vector( 6 DOWNTO 0 ) );
      END COMPONENT;

      COMPONENT nr_input
         PORT ( clk1 : IN  std_logic;
                rst  : IN  std_logic;
                sign : IN  std_logic;
                sute : IN  std_logic;
                unit : IN  std_logic;
                zeci : IN  std_logic;
                comp : OUT std_logic_vector( 7 DOWNTO 0 ) );
      END COMPONENT;

--------------------------------------------------------------------------------
-- All used signals are defined here                                          --
--------------------------------------------------------------------------------
   SIGNAL s_logisimBus0  : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus14 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus18 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus19 : std_logic_vector( 1 DOWNTO 0 );
   SIGNAL s_logisimBus20 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus21 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus22 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus27 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus30 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus32 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus33 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus34 : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus35 : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimBus36 : std_logic_vector( 6 DOWNTO 0 );
   SIGNAL s_logisimBus6  : std_logic_vector( 7 DOWNTO 0 );
   SIGNAL s_logisimBus8  : std_logic_vector( 3 DOWNTO 0 );
   SIGNAL s_logisimNet1  : std_logic;
   SIGNAL s_logisimNet10 : std_logic;
   SIGNAL s_logisimNet11 : std_logic;
   SIGNAL s_logisimNet12 : std_logic;
   SIGNAL s_logisimNet13 : std_logic;
   SIGNAL s_logisimNet15 : std_logic;
   SIGNAL s_logisimNet16 : std_logic;
   SIGNAL s_logisimNet17 : std_logic;
   SIGNAL s_logisimNet2  : std_logic;
   SIGNAL s_logisimNet23 : std_logic;
   SIGNAL s_logisimNet24 : std_logic;
   SIGNAL s_logisimNet25 : std_logic;
   SIGNAL s_logisimNet26 : std_logic;
   SIGNAL s_logisimNet28 : std_logic;
   SIGNAL s_logisimNet29 : std_logic;
   SIGNAL s_logisimNet3  : std_logic;
   SIGNAL s_logisimNet31 : std_logic;
   SIGNAL s_logisimNet37 : std_logic;
   SIGNAL s_logisimNet38 : std_logic;
   SIGNAL s_logisimNet39 : std_logic;
   SIGNAL s_logisimNet4  : std_logic;
   SIGNAL s_logisimNet40 : std_logic;
   SIGNAL s_logisimNet41 : std_logic;
   SIGNAL s_logisimNet42 : std_logic;
   SIGNAL s_logisimNet43 : std_logic;
   SIGNAL s_logisimNet44 : std_logic;
   SIGNAL s_logisimNet45 : std_logic;
   SIGNAL s_logisimNet46 : std_logic;
   SIGNAL s_logisimNet47 : std_logic;
   SIGNAL s_logisimNet48 : std_logic;
   SIGNAL s_logisimNet49 : std_logic;
   SIGNAL s_logisimNet5  : std_logic;
   SIGNAL s_logisimNet50 : std_logic;
   SIGNAL s_logisimNet7  : std_logic;
   SIGNAL s_logisimNet9  : std_logic;

BEGIN

   --------------------------------------------------------------------------------
   -- Here all input connections are defined                                     --
   --------------------------------------------------------------------------------
   s_logisimNet1  <= reset;
   s_logisimNet11 <= clk;
   s_logisimNet37 <= sign;
   s_logisimNet38 <= sute;
   s_logisimNet39 <= zeci;
   s_logisimNet40 <= unit;

   --------------------------------------------------------------------------------
   -- Here all output connections are defined                                    --
   --------------------------------------------------------------------------------
   anodes    <= s_logisimBus35(3 DOWNTO 0);
   cathodes  <= s_logisimBus36(6 DOWNTO 0);
   finish    <= s_logisimNet4;
   insert    <= s_logisimNet29;
   remainder <= s_logisimBus34(7 DOWNTO 0);
   waiting   <= s_logisimNet3;

   --------------------------------------------------------------------------------
   -- Here all in-lined components are defined                                   --
   --------------------------------------------------------------------------------

   -- Ground
    s_logisimNet41  <=  '0';


   -- Constant
    s_logisimNet42  <=  '1';


   -- Ground
    s_logisimNet43  <=  '0';


   -- Constant
    s_logisimNet44  <=  '1';


   -- Ground
    s_logisimNet45  <=  '0';


   -- Constant
    s_logisimNet46  <=  '1';


   -- Ground
    s_logisimNet47  <=  '0';


   -- Constant
    s_logisimNet48  <=  '1';


   -- Ground
    s_logisimNet49  <=  '0';


   -- Constant
    s_logisimNet50  <=  '1';


   -- Button: plus
   s_logisimBus8(3) <= logisimInputBubbles(0);

   -- Button: minus
   s_logisimBus8(2) <= logisimInputBubbles(1);

   -- Button: times
   s_logisimBus8(1) <= logisimInputBubbles(2);

   -- Button: div
   s_logisimBus8(0) <= logisimInputBubbles(3);

   -- Button: ok
   s_logisimNet13 <= logisimInputBubbles(4);

   --------------------------------------------------------------------------------
   -- Here all normal components are defined                                     --
   --------------------------------------------------------------------------------
   mem_reg_1 : mem_reg
      PORT MAP ( Clk  => s_logisimNet11,
                 Data => s_logisimBus27(7 DOWNTO 0),
                 Ld   => s_logisimNet2,
                 Q    => s_logisimBus14(7 DOWNTO 0),
                 Rst  => s_logisimNet1 );

   mem_reg_2 : mem_reg
      PORT MAP ( Clk  => s_logisimNet11,
                 Data => s_logisimBus0(7 DOWNTO 0),
                 Ld   => s_logisimNet25,
                 Q    => s_logisimBus20(7 DOWNTO 0),
                 Rst  => s_logisimNet17 );

   cu_1 : cu
      PORT MAP ( CLk     => s_logisimNet11,
                 Ld1     => s_logisimNet2,
                 OK      => s_logisimNet9,
                 Reset   => s_logisimNet1,
                 Waiting => s_logisimNet3,
                 div     => s_logisimNet5,
                 finish  => s_logisimNet4,
                 insert  => s_logisimNet29,
                 ld2     => s_logisimNet25,
                 minus   => s_logisimNet28,
                 plus    => s_logisimNet23,
                 times   => s_logisimNet16 );

   or_gate_1 : or_gate
      PORT MAP ( i1 => s_logisimNet1,
                 i2 => s_logisimNet2,
                 o  => s_logisimNet12 );

   mux4_1_1 : mux4_1
      PORT MAP ( clk => s_logisimNet31,
                 i1  => s_logisimBus21(7 DOWNTO 0),
                 i2  => s_logisimBus32(7 DOWNTO 0),
                 i3  => s_logisimBus22(7 DOWNTO 0),
                 i4  => s_logisimBus33(7 DOWNTO 0),
                 o   => s_logisimBus6(7 DOWNTO 0),
                 sel => s_logisimBus19(1 DOWNTO 0) );

   output_rem_1 : output_rem
      PORT MAP ( finish    => s_logisimNet4,
                 output    => s_logisimBus34(7 DOWNTO 0),
                 remainder => s_logisimBus30(7 DOWNTO 0),
                 sel       => s_logisimBus19(1 DOWNTO 0) );

   mux2_1_2 : mux2_1
      PORT MAP ( i1  => s_logisimBus0(7 DOWNTO 0),
                 i2  => s_logisimBus6(7 DOWNTO 0),
                 o   => s_logisimBus18(7 DOWNTO 0),
                 sel => s_logisimNet4 );

   dff_1 : dff
      PORT MAP ( Clk => s_logisimNet11,
                 D   => s_logisimNet12,
                 Q   => s_logisimNet17 );

   freq_div_1 : freq_div
      PORT MAP ( CLK_1   => s_logisimNet15,
                 CLK_100 => s_logisimNet11,
                 RESET   => s_logisimNet1 );

   mem_op_1 : mem_op
      PORT MAP ( Clk  => s_logisimNet11,
                 Data => s_logisimBus8(3 DOWNTO 0),
                 Q    => s_logisimBus19(1 DOWNTO 0),
                 Rst  => s_logisimNet1,
                 ld   => s_logisimBus8(3 DOWNTO 0) );

   debouncer_1 : debouncer
      PORT MAP ( BTN     => s_logisimBus8(3),
                 BTN_DB  => s_logisimNet23,
                 CLK_100 => s_logisimNet11,
                 R       => s_logisimNet41,
                 S       => s_logisimNet42 );

   debouncer_2 : debouncer
      PORT MAP ( BTN     => s_logisimBus8(2),
                 BTN_DB  => s_logisimNet28,
                 CLK_100 => s_logisimNet11,
                 R       => s_logisimNet43,
                 S       => s_logisimNet44 );

   debouncer_3 : debouncer
      PORT MAP ( BTN     => s_logisimBus8(1),
                 BTN_DB  => s_logisimNet16,
                 CLK_100 => s_logisimNet11,
                 R       => s_logisimNet45,
                 S       => s_logisimNet46 );

   debouncer_4 : debouncer
      PORT MAP ( BTN     => s_logisimBus8(0),
                 BTN_DB  => s_logisimNet5,
                 CLK_100 => s_logisimNet11,
                 R       => s_logisimNet47,
                 S       => s_logisimNet48 );

   debouncer_5 : debouncer
      PORT MAP ( BTN     => s_logisimNet13,
                 BTN_DB  => s_logisimNet9,
                 CLK_100 => s_logisimNet11,
                 R       => s_logisimNet49,
                 S       => s_logisimNet50 );

   mux2_1_1 : mux2_1
      PORT MAP ( i1  => s_logisimBus0(7 DOWNTO 0),
                 i2  => s_logisimBus6(7 DOWNTO 0),
                 o   => s_logisimBus27(7 DOWNTO 0),
                 sel => s_logisimNet4 );

   freq_div2_1 : freq_div2
      PORT MAP ( CLK_1   => s_logisimNet31,
                 CLK_100 => s_logisimNet11,
                 RESET   => s_logisimNet1 );


   --------------------------------------------------------------------------------
   -- Here all sub-circuits are defined                                          --
   --------------------------------------------------------------------------------

   ALU_1 : ALU
      PORT MAP ( difference => s_logisimBus32(7 DOWNTO 0),
                 nr1        => s_logisimBus14(7 DOWNTO 0),
                 nr2        => s_logisimBus20(7 DOWNTO 0),
                 product    => s_logisimBus22(7 DOWNTO 0),
                 quotient   => s_logisimBus33(7 DOWNTO 0),
                 remainder  => s_logisimBus30(7 DOWNTO 0),
                 sum        => s_logisimBus21(7 DOWNTO 0) );

   nr_output_1 : nr_output
      PORT MAP ( an     => s_logisimBus35(3 DOWNTO 0),
                 cat    => s_logisimBus36(6 DOWNTO 0),
                 clk100 => s_logisimNet11,
                 comp   => s_logisimBus18(7 DOWNTO 0) );

   nr_input_1 : nr_input
      PORT MAP ( clk1 => s_logisimNet15,
                 comp => s_logisimBus0(7 DOWNTO 0),
                 rst  => s_logisimNet17,
                 sign => s_logisimNet37,
                 sute => s_logisimNet38,
                 unit => s_logisimNet40,
                 zeci => s_logisimNet39 );

END platformIndependent;
