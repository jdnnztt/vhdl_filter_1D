----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.12.2026 12:12:44
-- Design Name: 
-- Module Name: cache_memory - cache_memory_arch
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

entity cache_memory is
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
end cache_memory;

architecture cache_memory_arch of cache_memory is

signal pix4, pix3, pix2, pix1, pix0 : std_logic_vector(Pixel_Width-1 downto 0);

component FlipFlop is
generic(Bus_Width: integer :=8);
Port ( D : in  STD_LOGIC_VECTOR (Bus_Width-1 downto 0);
           Q : out  STD_LOGIC_VECTOR (Bus_Width-1 downto 0);
           clk : in  STD_LOGIC;
           reset : in  STD_LOGIC;
           en : in  STD_LOGIC
			  );
end component;


begin
ff4 : FlipFLop generic map(Bus_Width =>Pixel_Width) port map(en=>en, clk=>clk, reset=>reset, D=> pixel_in, Q=>pix4);
ff3 : FlipFLop generic map(Bus_Width =>Pixel_Width) port map(en=>en, clk=>clk, reset=>reset, D=> pix4, Q=>pix3);
ff2 : FlipFLop generic map(Bus_Width =>Pixel_Width) port map(en=>en, clk=>clk, reset=>reset, D=> pix3, Q=>pix2);
ff1 : FlipFLop generic map(Bus_Width =>Pixel_Width) port map(en=>en, clk=>clk, reset=>reset, D=> pix2, Q=>pix1);
ff0 : FlipFlop generic map(Bus_Width =>Pixel_Width) port map(en=>en, clk=>clk, reset=>reset, D=> pix1, Q=>pix0);

p4 <= pix4;
p3 <= pix3;
p2 <= pix2;
p1 <= pix1;
p0 <= pix0;

end cache_memory_arch;
