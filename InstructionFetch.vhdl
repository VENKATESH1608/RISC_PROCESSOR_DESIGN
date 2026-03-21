library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity IFstage is port (
	
	clk: in std_logic;
	Addr : in std_logic_vector(15 downto 0);
	enable   :  in std_logic; 
	instr_out:  out std_logic_vector(15 downto 0); -- output of pipeline Fetch reg
	pc_out:  out std_logic_vector(15 downto 0)
);
end IFstage;

architecture behave of IFstage is 
    signal instr_wire : std_logic_vector(15 downto 0);
    signal pc : std_logic_vector(15 downto 0);
begin

	instr_mem: entity work.instr_Memory 
		port map(
			clk  => clk,
			Addr =>Addr,
			instr =>instr_wire
		);
		
		pc <= std_logic_vector(unsigned(Addr) + x"0002");
		
		pc_out <= pc;

	
end behave;
