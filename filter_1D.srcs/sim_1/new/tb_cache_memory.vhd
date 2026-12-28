----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.12.2026 15:29:54
-- Design Name: 
-- Module Name: tb_cache_memory - tb_cache_memory_arch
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_cache_memory is
--  Port ( );
end tb_cache_memory;

architecture tb_cache_memory_arch of tb_cache_memory is

component cache_memory is
Generic(Pixel_Width : integer :=8);
Port(pixel_in : in std_logic_vector (Pixel_Width-1 downto 0);
    en : in std_logic;
    reset : in std_logic;
    clk : in std_logic;
    p4 : out std_logic_vector(Pixel_Width-1 downto 0);
    p3 : out std_logic_vector(Pixel_Width-1 downto 0);
    p2 : out std_logic_vector(Pixel_Width-1 downto 0);
    p1 : out std_logic_vector(Pixel_Width-1 downto 0);
    p0 : out std_logic_vector(Pixel_Width-1 downto 0)
        );
end component;

constant TCLK: time:=30ns;
signal en, reset, clk: std_logic;
signal pixel_in, p4, p3, p2, p1, p0 : std_logic_vector(7 downto 0);

begin
cache_test : cache_memory generic map(Pixel_Width => 8) port map(en=>en, reset=>reset, clk=>clk, pixel_in=>pixel_in, p4=>p4, p3=>p3, p2=>p2, p1=>p1, p0=>p0);

horlogge : process
begin 
    clk <= '0';
    wait for TCLK/2;
    clk <= '1';
    wait for TCLK/2;
end process;

stimulus : process
begin
    reset <= '1';
    wait for TCLK;
    reset <= '0';
    en <= '1';
    pixel_in <= "00000001";
    wait for TCLK;
    pixel_in <= "00000010";
    wait for TCLK;
    pixel_in <= "00000100";
    wait for TCLK;
    pixel_in <= "00001000";
    wait for TCLK;
    pixel_in <= "00010000";
    wait;
end process;

end tb_cache_memory_arch;

