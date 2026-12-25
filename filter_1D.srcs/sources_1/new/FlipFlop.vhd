----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 25.12.2026 13:29:56
-- Design Name: 
-- Module Name: FlipFlop - FF_arch
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity FlipFlop is
generic(Bus_Width: integer :=8);
Port ( D : in  STD_LOGIC_VECTOR (Bus_Width-1 downto 0);
           Q : out  STD_LOGIC_VECTOR (Bus_Width-1 downto 0);
           clk : in  STD_LOGIC;
           reset : in  STD_LOGIC;
           en : in  STD_LOGIC
			  );
end FlipFlop;

architecture FF_arch of FlipFlop is

signal temp : STD_LOGIC_VECTOR (Bus_Width-1 downto 0);

begin

process(clk, reset)
begin
    if(reset = '1') then temp <= (others => '0');
    elsif(clk'event and clk = '1')
    then
        if(en ='1') then temp <= D;
        end if;
    end if;
end process;
Q <= temp;


end FF_arch;
