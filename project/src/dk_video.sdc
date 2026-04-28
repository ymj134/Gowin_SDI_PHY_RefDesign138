//Copyright (C)2014-2026 GOWIN Semiconductor Corporation.
//All rights reserved.
//File Title: Timing Constraints file
//Tool Version: V1.9.12.01 (64-bit) 
//Created Time: 2026-01-16 18:06:39
create_clock -name sclk -period 20 -waveform {0 10} [get_nets {sclk}] -add
create_clock -name I_pcm2706_bclk -period 325.52 -waveform {0 162.76} [get_ports {I_pcm2706_bclk}] -add
create_clock -name I_audio_refclk -period 81.38 -waveform {0 40.69} [get_ports {I_audio_refclk}] -add
create_clock -name sdi_phy_drp_clk -period 10 -waveform {0 5} [get_nets {sdi_phy_drp_clk}] -add
create_clock -name sdi_phy_tx_clk -period 6.734 -waveform {0 3.367} [get_nets {sdi_phy_tx_clk}] -add
create_clock -name sdi_phy_rx_clk -period 6.734 -waveform {0 3.367} [get_nets {sdi_phy_rx_clk}] -add
set_false_path -from [get_clocks {sclk}] -to [get_clocks {sdi_phy_tx_clk}] 
set_false_path -from [get_clocks {sdi_phy_tx_clk}] -to [get_clocks {sclk}] 
set_false_path -from [get_clocks {sclk}] -to [get_clocks {sdi_phy_rx_clk}] 
set_false_path -from [get_clocks {sdi_phy_rx_clk}] -to [get_clocks {sclk}] 
set_false_path -from [get_clocks {sclk}] -to [get_clocks {sdi_phy_drp_clk}] 
set_false_path -from [get_clocks {sdi_phy_drp_clk}] -to [get_clocks {sclk}] 
set_false_path -from [get_clocks {sdi_phy_drp_clk}] -to [get_clocks {sdi_phy_rx_clk}] 
set_false_path -from [get_clocks {sdi_phy_rx_clk}] -to [get_clocks {sdi_phy_drp_clk}] 
