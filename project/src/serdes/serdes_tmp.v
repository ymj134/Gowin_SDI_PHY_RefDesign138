//Copyright (C)2014-2025 Gowin Semiconductor Corporation.
//All rights reserved.
//File Title: Template file for instantiation
//Tool Version: V1.9.12.01 (64-bit)
//IP Version: 1.0
//Part Number: GW5AST-LV138FPG676AC2/I1
//Device: GW5AST-138
//Device Version: C
//Created Time: Fri Jan 16 18:01:20 2026

//Change the instance name and port connections to the signal names
//--------Copy here to design--------

    SerDes_Top your_instance_name(
        .SDI_PHY_Top_tx_clk_o(SDI_PHY_Top_tx_clk_o), //output SDI_PHY_Top_tx_clk_o
        .SDI_PHY_Top_rx_clk_o(SDI_PHY_Top_rx_clk_o), //output SDI_PHY_Top_rx_clk_o
        .SDI_PHY_Top_rx_data_o(SDI_PHY_Top_rx_data_o), //output [87:0] SDI_PHY_Top_rx_data_o
        .SDI_PHY_Top_drp_clk_o(SDI_PHY_Top_drp_clk_o), //output SDI_PHY_Top_drp_clk_o
        .SDI_PHY_Top_drp_ready_o(SDI_PHY_Top_drp_ready_o), //output SDI_PHY_Top_drp_ready_o
        .SDI_PHY_Top_drp_rdvld_o(SDI_PHY_Top_drp_rdvld_o), //output SDI_PHY_Top_drp_rdvld_o
        .SDI_PHY_Top_drp_rddata_o(SDI_PHY_Top_drp_rddata_o), //output [31:0] SDI_PHY_Top_drp_rddata_o
        .SDI_PHY_Top_drp_resp_o(SDI_PHY_Top_drp_resp_o), //output SDI_PHY_Top_drp_resp_o
        .SDI_PHY_Top_pma_rst_n_i(SDI_PHY_Top_pma_rst_n_i), //input SDI_PHY_Top_pma_rst_n_i
        .SDI_PHY_Top_pcs_tx_rst_i(SDI_PHY_Top_pcs_tx_rst_i), //input SDI_PHY_Top_pcs_tx_rst_i
        .SDI_PHY_Top_tx_fifo_wren_i(SDI_PHY_Top_tx_fifo_wren_i), //input SDI_PHY_Top_tx_fifo_wren_i
        .SDI_PHY_Top_tx_data_i(SDI_PHY_Top_tx_data_i), //input [79:0] SDI_PHY_Top_tx_data_i
        .SDI_PHY_Top_pcs_rx_rst_i(SDI_PHY_Top_pcs_rx_rst_i), //input SDI_PHY_Top_pcs_rx_rst_i
        .SDI_PHY_Top_rx_fifo_rden_i(SDI_PHY_Top_rx_fifo_rden_i), //input SDI_PHY_Top_rx_fifo_rden_i
        .SDI_PHY_Top_drp_addr_i(SDI_PHY_Top_drp_addr_i), //input [23:0] SDI_PHY_Top_drp_addr_i
        .SDI_PHY_Top_drp_wren_i(SDI_PHY_Top_drp_wren_i), //input SDI_PHY_Top_drp_wren_i
        .SDI_PHY_Top_drp_wrdata_i(SDI_PHY_Top_drp_wrdata_i), //input [31:0] SDI_PHY_Top_drp_wrdata_i
        .SDI_PHY_Top_drp_strb_i(SDI_PHY_Top_drp_strb_i), //input [7:0] SDI_PHY_Top_drp_strb_i
        .SDI_PHY_Top_drp_rden_i(SDI_PHY_Top_drp_rden_i) //input SDI_PHY_Top_drp_rden_i
    );

//--------Copy end-------------------
