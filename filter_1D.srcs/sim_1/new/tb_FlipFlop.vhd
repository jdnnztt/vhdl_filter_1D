----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 25.12.2026 13:32:43
-- Design Name: 
-- Module Name: tb_FlipFlop - tb_FlipFlop_arch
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

entity tb_FlipFlop is
--  Port ( );
end tb_FlipFlop;

architecture tb_FlipFlop_arch of tb_FlipFlop is

component FlipFlop is
generic(Bus_Width: integer :=8);
Port ( D : in  STD_LOGIC_VECTOR (7 downto 0);
           Q : out  STD_LOGIC_VECTOR (7 downto 0);
           clk : in  STD_LOGIC;
           reset : in  STD_LOGIC;
           en : in  STD_LOGIC
			  );
end component;

signal D, Q : STD_LOGIC_VECTOR (7 downto 0);
signal clk, reset, en : STD_LOGIC;
constant TCLK: time:=30ns;

begin
f1: FlipFlop generic map(Bus_Width => 8) port map(D => D, Q => Q, clk => clk, reset => reset, en => en);

clock: process
begin
    clk <= '0';
    wait for TCLK/2;
    clk <= '1';
    wait for TCLK/2;
end process;

stimulus: process
begin
    reset<='1';
    wait for TCLK;
    reset<='0';
    en <='1';
    D<="00000001";
    wait for TCLK;
    D<="00000011";
    wait for TCLK;
    reset<='1';
    wait;
end process;

end tb_FlipFlop_arch;
