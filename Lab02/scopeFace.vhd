


----------------------------------------------------------------------------------
-- Include proper comment header block
-- ***Do not use mod operator in this code***
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use work.scopeToHdmi_package.all;

entity scopeFace is
    PORT ( 	clk: in  STD_LOGIC;
         resetn : in  STD_LOGIC;
         pixelHorz : in  STD_LOGIC_VECTOR(VIDEO_WIDTH_IN_BITS - 1 downto 0);
         pixelVert : in  STD_LOGIC_VECTOR(VIDEO_WIDTH_IN_BITS -1 downto 0);
         triggerVolt: in STD_LOGIC_VECTOR (VIDEO_WIDTH_IN_BITS - 1 downto 0);
         triggerTime: in STD_LOGIC_VECTOR (VIDEO_WIDTH_IN_BITS - 1 downto 0);
         red : out  STD_LOGIC_VECTOR(7 downto 0);
         green : out  STD_LOGIC_VECTOR(7 downto 0);
         blue : out  STD_LOGIC_VECTOR(7 downto 0);
         ch1: in STD_LOGIC;
         ch1Enb: in STD_LOGIC;
         ch2: in STD_LOGIC;
         ch2Enb: in STD_LOGIC);
end scopeFace;

architecture Behavioral of scopeFace is

    -- Set these signals to '1' when the features should be drawn at the current pixelHorz, pixelVert 
    -- cordinate.  These act like Feature Booleans which you will use in the process(clk) to set the 
    -- correct RGB for this pixel location. Finish and add more.
    signal borderH, borderV, triggerV, triggerT, ch1Trace, ch2Trace, hatchH, hatchV, gridH, gridV : STD_LOGIC;
begin 
    process(clk)
    begin 
    if rising_edge (clk) then
            if (resetn = '0') then
                red <= (others => '0');
                green <= (others => '0');
                blue <= (others => '0');
            else
                if ((borderH = '1') or (borderV = '1')) then
                    red <= BORDER_R;
                    green <= BORDER_G;
                    blue <= BORDER_B;
                elsif ((triggerV = '1') or (triggerT = '1')) then
                    red <= TRIGGER_R;
                    green <= TRIGGER_G;
                    blue <= TRIGGER_B;
                elsif (ch1Trace = '1') then
                    red <= CH1_R;
                    green <= CH1_G;
                    blue <= CH1_B;
                elsif (ch2Trace = '1') then
                    red <= CH2_R;
                    green <= CH2_G;
                    blue <= CH2_B;
                elsif ((hatchH = '1') or (hatchV = '1')) then 
                    red <= GRID_R;
                    green <= GRID_G;
                    blue <= GRID_B;
                elsif ((gridH = '1') or (gridV = '1')) then 
                    red <= GRID_R;
                    green <= GRID_G;
                    blue <= GRID_B;
                else
                    red <= X"00";
                    green <= X"00";
                    blue <= X"00";
                end if;
             end if;
     end if;
end process;





    ---------------------------------------------------------------------
    -- Use the Feature Booleans to set the RGB at this pixel location.
    -- The waveforms should sit "on top" of the grid.
    ---------------------------------------------------------------------



    borderH <=	'1' when (
        (((pixelVert > 99) and (pixelVert < 110)) or (pixelVert > 709)) and ((pixelHorz > 109) and (pixelHorz < 1020))
    ) else '0';

    borderV <=	'1' when (
        (((pixelHorz > 99) and (pixelHorz < 110)) or ((pixelHorz > 1009) and (pixelHorz < 1020))) and ((pixelVert > 99) or (pixelVert < 720))
    ) else '0';

    gridH <=	'1' when (
        ((pixelHorz > 109) and ((pixelHorz < 1090)) and ((pixelVert = 170) or (pixelVert = 230) or (pixelVert = 290) or (pixelVert = 350) or (pixelVert = 410) or (pixelVert = 470) or (pixelVert = 530) or (pixelVert = 590) or (pixelVert = 650)
    ))) else '0';

    gridV <=	'1' when (
        ((pixelVert > 110) and ((pixelVert < 709)) and ((pixelHorz = 200) or (pixelHorz = 290) or (pixelHorz = 380) or (pixelHorz = 470) or (pixelHorz = 560) or (pixelHorz = 650) or (pixelHorz = 740) or (pixelHorz = 830) or (pixelHorz = 920)
    ))) else '0';

    hatchH <=	'1' when (
        ((pixelHorz > 554) or (pixelHorz < 565)) and (pixelVert = 122)
    ) else '0';

    hatchV <=	'1' when (
        ((pixelVert > 404) or (pixelVert < 415)) and (pixelHorz = 122)
    ) else '0';

    triggerV <=	'1' when (
        ((pixelVert < (triggerVolt + 6 - pixelHorz + 111)) and (pixelVert > triggerVolt - 6 + pixelHorz - 111)) and ((pixelHorz > 109) and (pixelHorz < 116)) 
    ) else '0';

    triggerT <=	'1' when (
        ((pixelHorz < (triggerTime + 6 - pixelVert + 111)) and (pixelHorz > triggerTime - 6 + pixelVert - 111)) and ((pixelVert > 109) and (pixelVert < 116)) 
    ) else '0';

    ch1Trace <= '1' when (
        ((pixelHorz > 110) and (pixelVert < 710)) and (pixelHorz = pixelVert) 
    ) else '0';

    ch2Trace <= '1' when (
        ((pixelHorz > 110) and (pixelHorz < 1010)) and (pixelVert = triggerVolt)
    ) else '0';


end Behavioral;







