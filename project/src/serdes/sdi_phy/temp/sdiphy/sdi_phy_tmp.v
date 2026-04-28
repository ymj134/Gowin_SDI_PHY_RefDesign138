//Copyright (C)2014-2025 Gowin Semiconductor Corporation.
//All rights reserved.
//File Title: Template file for instantiation
//Tool Version: V1.9.12.01 (64-bit)
//Part Number: GW5AST-LV138FPG676AC2/I1
//Device: GW5AST-138
//Device Version: C
//Created Time: Fri Jan 16 18:01:18 2026

//Change the instance name and port connections to the signal names
//--------Copy here to design--------

	SDI_PHY_Top your_instance_name(
		.serdes_pma_rst_n_o(serdes_pma_rst_n_o), //output serdes_pma_rst_n_o
		.serdes_pcs_tx_clk_i(serdes_pcs_tx_clk_i), //input serdes_pcs_tx_clk_i
		.serdes_fabric_tx_clk_o(serdes_fabric_tx_clk_o), //output serdes_fabric_tx_clk_o
		.serdes_txdata_o(serdes_txdata_o), //output [79:0] serdes_txdata_o
		.serdes_tx_fifo_wren_o(serdes_tx_fifo_wren_o), //output serdes_tx_fifo_wren_o
		.serdes_pcs_tx_rst_o(serdes_pcs_tx_rst_o), //output serdes_pcs_tx_rst_o
		.serdes_pcs_rx_clk_i(serdes_pcs_rx_clk_i), //input serdes_pcs_rx_clk_i
		.serdes_fabric_rx_clk_o(serdes_fabric_rx_clk_o), //output serdes_fabric_rx_clk_o
		.serdes_rxdata_i(serdes_rxdata_i), //input [87:0] serdes_rxdata_i
		.serdes_rx_fifo_rden_o(serdes_rx_fifo_rden_o), //output serdes_rx_fifo_rden_o
		.serdes_pcs_rx_rst_o(serdes_pcs_rx_rst_o), //output serdes_pcs_rx_rst_o
		.pma_rst_n_i(pma_rst_n_i), //input pma_rst_n_i
		.pcs_tx_rst_i(pcs_tx_rst_i), //input pcs_tx_rst_i
		.tx_fifo_wren_i(tx_fifo_wren_i), //input tx_fifo_wren_i
		.tx_data_i(tx_data_i), //input [79:0] tx_data_i
		.tx_clk_o(tx_clk_o), //output tx_clk_o
		.pcs_rx_rst_i(pcs_rx_rst_i), //input pcs_rx_rst_i
		.rx_fifo_rden_i(rx_fifo_rden_i), //input rx_fifo_rden_i
		.rx_clk_o(rx_clk_o), //output rx_clk_o
		.rx_data_o(rx_data_o), //output [87:0] rx_data_o
		.drp_clk_o(drp_clk_o), //output drp_clk_o
		.drp_addr_i(drp_addr_i), //input [23:0] drp_addr_i
		.drp_wren_i(drp_wren_i), //input drp_wren_i
		.drp_wrdata_i(drp_wrdata_i), //input [31:0] drp_wrdata_i
		.drp_strb_i(drp_strb_i), //input [7:0] drp_strb_i
		.drp_ready_o(drp_ready_o), //output drp_ready_o
		.drp_rden_i(drp_rden_i), //input drp_rden_i
		.drp_rdvld_o(drp_rdvld_o), //output drp_rdvld_o
		.drp_rddata_o(drp_rddata_o), //output [31:0] drp_rddata_o
		.drp_resp_o(drp_resp_o), //output drp_resp_o
		.drp_clk_i(drp_clk_i), //input drp_clk_i
		.drp_addr_o(drp_addr_o), //output [23:0] drp_addr_o
		.drp_wren_o(drp_wren_o), //output drp_wren_o
		.drp_wrdata_o(drp_wrdata_o), //output [31:0] drp_wrdata_o
		.drp_strb_o(drp_strb_o), //output [7:0] drp_strb_o
		.drp_ready_i(drp_ready_i), //input drp_ready_i
		.drp_rden_o(drp_rden_o), //output drp_rden_o
		.drp_rdvld_i(drp_rdvld_i), //input drp_rdvld_i
		.drp_rddata_i(drp_rddata_i), //input [31:0] drp_rddata_i
		.drp_resp_i(drp_resp_i) //input drp_resp_i
	);

//--------Copy end-------------------
