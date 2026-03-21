library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pipeline_fetch is port (

	clk      :  in std_logic;
	enable   :  in std_logic; --active low enable
	instr_in :  in std_logic_vector(15 downto 0);
	pc_in    :  in std_logic_vector(15 downto 0);
	pc_out   :  out std_logic_vector(15 downto 0);
	instr_out:  out std_logic_vector(15 downto 0)
);
end pipeline_fetch;

architecture behave of pipeline_fetch is 
begin
	process(clk)
	begin
		if (rising_edge(clk)) then
		   if (enable = '1') then
			instr_out <= instr_in;
			pc_out <= pc_in;
		else
			instr_out <=x"0000";  --flush / stall for control hazards
			pc_out <= x"0000";
		end if ;
		end if;
			
	end process;
end behave;
