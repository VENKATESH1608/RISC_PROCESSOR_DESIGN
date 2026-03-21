library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pipeline_decode is port (
	clk : in std_logic ;
	--R0 : in std_logic_vector(15 downto 0);

	pc_in : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
	A1: in STD_LOGIC_VECTOR(2 DOWNTO 0);
	A2: in STD_LOGIC_VECTOR(2 DOWNTO 0);
	A3: in STD_LOGIC_VECTOR(2 DOWNTO 0);	
	enable : in std_logic; --active low
	clr  : in std_logic ;
	sign_extension_6bit: in std_logic_vector(5 downto 0);
	sign_extension_9bit : in std_logic_vector (8 downto 0);	
	
	--output
	RF_A1: out STD_LOGIC_VECTOR(2 DOWNTO 0);
	RF_A2: out STD_LOGIC_VECTOR(2 DOWNTO 0);
	RF_A3: out STD_LOGIC_VECTOR(2 DOWNTO 0);	
	pc_out   : out STD_LOGIC_VECTOR(15 DOWNTO 0);
	sign_extension_6bit_out : out std_logic_vector(5 downto 0);
	sign_extension_9bit_out : out std_logic_vector (8 downto 0)
	
);
end pipeline_decode;

architecture behave of pipeline_decode is 

begin
	process(clk)
	begin
		if rising_edge(clk) then
			if (clr = '1') then
			--instr_out <=x"0000";  --flush / stall for control hazards
			 pc_out <= x"0000";
			 RF_A1     <= "000";   -- zero out on flush
   			 RF_A2     <= "000";
   			 RF_A3     <= "000";
			-- R0_out <= x"0000";
			sign_extension_6bit_out <= "000000";
			sign_extension_9bit_out <=  "000000000";
			
			elsif (enable = '1') then
			RF_A1 <= A1;
			RF_A2 <=A2;
			RF_A3 <=A3;
			--instr_out <=instr_in;
			pc_out<=pc_in;
			sign_extension_6bit_out <= sign_extension_6bit;
			sign_extension_9bit_out <=  sign_extension_9bit;			
			end if; 
		end if; 
	end process;
end behave;
