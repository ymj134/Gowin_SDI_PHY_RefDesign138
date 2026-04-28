//Copyright (C)2014-2025 Gowin Semiconductor Corporation.
//All rights reserved.
//File Title: Template file for instantiation
//Tool Version: V1.9.12.01 (64-bit)
//IP Version: 1.4
//Part Number: GW5AST-LV138FPG676AC2/I1
//Device: GW5AST-138
//Device Version: C
//Created Time: Fri Jan 16 17:57:23 2026

//Change the instance name and port connections to the signal names
//--------Copy here to design--------

	SDI_Encoder_Top your_instance_name(
		.I_rst_n(I_rst_n), //input I_rst_n
		.I_level(I_level), //input [1:0] I_level
		.I_rate(I_rate), //input [2:0] I_rate
		.I_hres(I_hres), //input [15:0] I_hres
		.I_vres(I_vres), //input [15:0] I_vres
		.I_ver_fre(I_ver_fre), //input [2:0] I_ver_fre
		.I_interlace_trans(I_interlace_trans), //input I_interlace_trans
		.I_interlace(I_interlace), //input I_interlace
		.I_color(I_color), //input I_color
		.I_mfactor(I_mfactor), //input I_mfactor
		.I_pixbit(I_pixbit), //input I_pixbit
		.I_pixstruc(I_pixstruc), //input [1:0] I_pixstruc
		.I_clk(I_clk), //input I_clk
		.I_fld(I_fld), //input I_fld
		.I_vs(I_vs), //input I_vs
		.I_hs(I_hs), //input I_hs
		.I_de(I_de), //input I_de
		.I_data(I_data), //input [39:0] I_data
		.I_audio_g1_de(I_audio_g1_de), //input I_audio_g1_de
		.I_audio_g1_data(I_audio_g1_data), //input [95:0] I_audio_g1_data
		.O_audio_req(O_audio_req), //output O_audio_req
		.O_data(O_data) //output [79:0] O_data
	);

//--------Copy end-------------------
