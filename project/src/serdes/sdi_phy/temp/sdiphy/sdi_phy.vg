//
//Written by GowinSynthesis
//Tool Version "V1.9.12.01 (64-bit)"
//Fri Jan 16 18:01:18 2026

//Source file index table:
//file0 "\C:/Gowin/Gowin_V1.9.12.01_x64/IDE/ipcore/SERDES_IP/IPlib/SDIPHY/data/sdi_phy_top.v"
//file1 "\C:/Gowin/Gowin_V1.9.12.01_x64/IDE/ipcore/SERDES_IP/IPlib/SDIPHY/data/sdi_phy_wrapper.v"
`timescale 100 ps/100 ps
module SDI_PHY_Top (
  serdes_pma_rst_n_o,
  serdes_pcs_tx_clk_i,
  serdes_fabric_tx_clk_o,
  serdes_txdata_o,
  serdes_tx_fifo_wren_o,
  serdes_pcs_tx_rst_o,
  serdes_pcs_rx_clk_i,
  serdes_fabric_rx_clk_o,
  serdes_rxdata_i,
  serdes_rx_fifo_rden_o,
  serdes_pcs_rx_rst_o,
  pma_rst_n_i,
  pcs_tx_rst_i,
  tx_fifo_wren_i,
  tx_data_i,
  tx_clk_o,
  pcs_rx_rst_i,
  rx_fifo_rden_i,
  rx_clk_o,
  rx_data_o,
  drp_clk_o,
  drp_addr_i,
  drp_wren_i,
  drp_wrdata_i,
  drp_strb_i,
  drp_ready_o,
  drp_rden_i,
  drp_rdvld_o,
  drp_rddata_o,
  drp_resp_o,
  drp_clk_i,
  drp_addr_o,
  drp_wren_o,
  drp_wrdata_o,
  drp_strb_o,
  drp_ready_i,
  drp_rden_o,
  drp_rdvld_i,
  drp_rddata_i,
  drp_resp_i
)
;
output serdes_pma_rst_n_o;
input serdes_pcs_tx_clk_i;
output serdes_fabric_tx_clk_o;
output [79:0] serdes_txdata_o;
output serdes_tx_fifo_wren_o;
output serdes_pcs_tx_rst_o;
input serdes_pcs_rx_clk_i;
output serdes_fabric_rx_clk_o;
input [87:0] serdes_rxdata_i;
output serdes_rx_fifo_rden_o;
output serdes_pcs_rx_rst_o;
input pma_rst_n_i;
input pcs_tx_rst_i;
input tx_fifo_wren_i;
input [79:0] tx_data_i;
output tx_clk_o;
input pcs_rx_rst_i;
input rx_fifo_rden_i;
output rx_clk_o;
output [87:0] rx_data_o;
output drp_clk_o;
input [23:0] drp_addr_i;
input drp_wren_i;
input [31:0] drp_wrdata_i;
input [7:0] drp_strb_i;
output drp_ready_o;
input drp_rden_i;
output drp_rdvld_o;
output [31:0] drp_rddata_o;
output drp_resp_o;
input drp_clk_i;
output [23:0] drp_addr_o;
output drp_wren_o;
output [31:0] drp_wrdata_o;
output [7:0] drp_strb_o;
input drp_ready_i;
output drp_rden_o;
input drp_rdvld_i;
input [31:0] drp_rddata_i;
input drp_resp_i;
wire VCC;
wire GND;
  VCC VCC_cZ (
    .V(VCC)
);
  GND GND_cZ (
    .G(GND)
);
  GSR GSR (
    .GSRI(VCC) 
);
assign serdes_pma_rst_n_o = pma_rst_n_i;
assign serdes_fabric_tx_clk_o = serdes_pcs_tx_clk_i;
assign serdes_txdata_o[0] = tx_data_i[0];
assign serdes_txdata_o[1] = tx_data_i[1];
assign serdes_txdata_o[2] = tx_data_i[2];
assign serdes_txdata_o[3] = tx_data_i[3];
assign serdes_txdata_o[4] = tx_data_i[4];
assign serdes_txdata_o[5] = tx_data_i[5];
assign serdes_txdata_o[6] = tx_data_i[6];
assign serdes_txdata_o[7] = tx_data_i[7];
assign serdes_txdata_o[8] = tx_data_i[8];
assign serdes_txdata_o[9] = tx_data_i[9];
assign serdes_txdata_o[10] = tx_data_i[10];
assign serdes_txdata_o[11] = tx_data_i[11];
assign serdes_txdata_o[12] = tx_data_i[12];
assign serdes_txdata_o[13] = tx_data_i[13];
assign serdes_txdata_o[14] = tx_data_i[14];
assign serdes_txdata_o[15] = tx_data_i[15];
assign serdes_txdata_o[16] = tx_data_i[16];
assign serdes_txdata_o[17] = tx_data_i[17];
assign serdes_txdata_o[18] = tx_data_i[18];
assign serdes_txdata_o[19] = tx_data_i[19];
assign serdes_txdata_o[20] = tx_data_i[20];
assign serdes_txdata_o[21] = tx_data_i[21];
assign serdes_txdata_o[22] = tx_data_i[22];
assign serdes_txdata_o[23] = tx_data_i[23];
assign serdes_txdata_o[24] = tx_data_i[24];
assign serdes_txdata_o[25] = tx_data_i[25];
assign serdes_txdata_o[26] = tx_data_i[26];
assign serdes_txdata_o[27] = tx_data_i[27];
assign serdes_txdata_o[28] = tx_data_i[28];
assign serdes_txdata_o[29] = tx_data_i[29];
assign serdes_txdata_o[30] = tx_data_i[30];
assign serdes_txdata_o[31] = tx_data_i[31];
assign serdes_txdata_o[32] = tx_data_i[32];
assign serdes_txdata_o[33] = tx_data_i[33];
assign serdes_txdata_o[34] = tx_data_i[34];
assign serdes_txdata_o[35] = tx_data_i[35];
assign serdes_txdata_o[36] = tx_data_i[36];
assign serdes_txdata_o[37] = tx_data_i[37];
assign serdes_txdata_o[38] = tx_data_i[38];
assign serdes_txdata_o[39] = tx_data_i[39];
assign serdes_txdata_o[40] = tx_data_i[40];
assign serdes_txdata_o[41] = tx_data_i[41];
assign serdes_txdata_o[42] = tx_data_i[42];
assign serdes_txdata_o[43] = tx_data_i[43];
assign serdes_txdata_o[44] = tx_data_i[44];
assign serdes_txdata_o[45] = tx_data_i[45];
assign serdes_txdata_o[46] = tx_data_i[46];
assign serdes_txdata_o[47] = tx_data_i[47];
assign serdes_txdata_o[48] = tx_data_i[48];
assign serdes_txdata_o[49] = tx_data_i[49];
assign serdes_txdata_o[50] = tx_data_i[50];
assign serdes_txdata_o[51] = tx_data_i[51];
assign serdes_txdata_o[52] = tx_data_i[52];
assign serdes_txdata_o[53] = tx_data_i[53];
assign serdes_txdata_o[54] = tx_data_i[54];
assign serdes_txdata_o[55] = tx_data_i[55];
assign serdes_txdata_o[56] = tx_data_i[56];
assign serdes_txdata_o[57] = tx_data_i[57];
assign serdes_txdata_o[58] = tx_data_i[58];
assign serdes_txdata_o[59] = tx_data_i[59];
assign serdes_txdata_o[60] = tx_data_i[60];
assign serdes_txdata_o[61] = tx_data_i[61];
assign serdes_txdata_o[62] = tx_data_i[62];
assign serdes_txdata_o[63] = tx_data_i[63];
assign serdes_txdata_o[64] = tx_data_i[64];
assign serdes_txdata_o[65] = tx_data_i[65];
assign serdes_txdata_o[66] = tx_data_i[66];
assign serdes_txdata_o[67] = tx_data_i[67];
assign serdes_txdata_o[68] = tx_data_i[68];
assign serdes_txdata_o[69] = tx_data_i[69];
assign serdes_txdata_o[70] = tx_data_i[70];
assign serdes_txdata_o[71] = tx_data_i[71];
assign serdes_txdata_o[72] = tx_data_i[72];
assign serdes_txdata_o[73] = tx_data_i[73];
assign serdes_txdata_o[74] = tx_data_i[74];
assign serdes_txdata_o[75] = tx_data_i[75];
assign serdes_txdata_o[76] = tx_data_i[76];
assign serdes_txdata_o[77] = tx_data_i[77];
assign serdes_txdata_o[78] = tx_data_i[78];
assign serdes_txdata_o[79] = tx_data_i[79];
assign serdes_tx_fifo_wren_o = tx_fifo_wren_i;
assign serdes_pcs_tx_rst_o = pcs_tx_rst_i;
assign serdes_fabric_rx_clk_o = serdes_pcs_rx_clk_i;
assign serdes_rx_fifo_rden_o = rx_fifo_rden_i;
assign serdes_pcs_rx_rst_o = pcs_rx_rst_i;
assign tx_clk_o = serdes_pcs_tx_clk_i;
assign rx_clk_o = serdes_pcs_rx_clk_i;
assign rx_data_o[0] = serdes_rxdata_i[0];
assign rx_data_o[1] = serdes_rxdata_i[1];
assign rx_data_o[2] = serdes_rxdata_i[2];
assign rx_data_o[3] = serdes_rxdata_i[3];
assign rx_data_o[4] = serdes_rxdata_i[4];
assign rx_data_o[5] = serdes_rxdata_i[5];
assign rx_data_o[6] = serdes_rxdata_i[6];
assign rx_data_o[7] = serdes_rxdata_i[7];
assign rx_data_o[8] = serdes_rxdata_i[8];
assign rx_data_o[9] = serdes_rxdata_i[9];
assign rx_data_o[10] = serdes_rxdata_i[10];
assign rx_data_o[11] = serdes_rxdata_i[11];
assign rx_data_o[12] = serdes_rxdata_i[12];
assign rx_data_o[13] = serdes_rxdata_i[13];
assign rx_data_o[14] = serdes_rxdata_i[14];
assign rx_data_o[15] = serdes_rxdata_i[15];
assign rx_data_o[16] = serdes_rxdata_i[16];
assign rx_data_o[17] = serdes_rxdata_i[17];
assign rx_data_o[18] = serdes_rxdata_i[18];
assign rx_data_o[19] = serdes_rxdata_i[19];
assign rx_data_o[20] = serdes_rxdata_i[20];
assign rx_data_o[21] = serdes_rxdata_i[21];
assign rx_data_o[22] = serdes_rxdata_i[22];
assign rx_data_o[23] = serdes_rxdata_i[23];
assign rx_data_o[24] = serdes_rxdata_i[24];
assign rx_data_o[25] = serdes_rxdata_i[25];
assign rx_data_o[26] = serdes_rxdata_i[26];
assign rx_data_o[27] = serdes_rxdata_i[27];
assign rx_data_o[28] = serdes_rxdata_i[28];
assign rx_data_o[29] = serdes_rxdata_i[29];
assign rx_data_o[30] = serdes_rxdata_i[30];
assign rx_data_o[31] = serdes_rxdata_i[31];
assign rx_data_o[32] = serdes_rxdata_i[32];
assign rx_data_o[33] = serdes_rxdata_i[33];
assign rx_data_o[34] = serdes_rxdata_i[34];
assign rx_data_o[35] = serdes_rxdata_i[35];
assign rx_data_o[36] = serdes_rxdata_i[36];
assign rx_data_o[37] = serdes_rxdata_i[37];
assign rx_data_o[38] = serdes_rxdata_i[38];
assign rx_data_o[39] = serdes_rxdata_i[39];
assign rx_data_o[40] = serdes_rxdata_i[40];
assign rx_data_o[41] = serdes_rxdata_i[41];
assign rx_data_o[42] = serdes_rxdata_i[42];
assign rx_data_o[43] = serdes_rxdata_i[43];
assign rx_data_o[44] = serdes_rxdata_i[44];
assign rx_data_o[45] = serdes_rxdata_i[45];
assign rx_data_o[46] = serdes_rxdata_i[46];
assign rx_data_o[47] = serdes_rxdata_i[47];
assign rx_data_o[48] = serdes_rxdata_i[48];
assign rx_data_o[49] = serdes_rxdata_i[49];
assign rx_data_o[50] = serdes_rxdata_i[50];
assign rx_data_o[51] = serdes_rxdata_i[51];
assign rx_data_o[52] = serdes_rxdata_i[52];
assign rx_data_o[53] = serdes_rxdata_i[53];
assign rx_data_o[54] = serdes_rxdata_i[54];
assign rx_data_o[55] = serdes_rxdata_i[55];
assign rx_data_o[56] = serdes_rxdata_i[56];
assign rx_data_o[57] = serdes_rxdata_i[57];
assign rx_data_o[58] = serdes_rxdata_i[58];
assign rx_data_o[59] = serdes_rxdata_i[59];
assign rx_data_o[60] = serdes_rxdata_i[60];
assign rx_data_o[61] = serdes_rxdata_i[61];
assign rx_data_o[62] = serdes_rxdata_i[62];
assign rx_data_o[63] = serdes_rxdata_i[63];
assign rx_data_o[64] = serdes_rxdata_i[64];
assign rx_data_o[65] = serdes_rxdata_i[65];
assign rx_data_o[66] = serdes_rxdata_i[66];
assign rx_data_o[67] = serdes_rxdata_i[67];
assign rx_data_o[68] = serdes_rxdata_i[68];
assign rx_data_o[69] = serdes_rxdata_i[69];
assign rx_data_o[70] = serdes_rxdata_i[70];
assign rx_data_o[71] = serdes_rxdata_i[71];
assign rx_data_o[72] = serdes_rxdata_i[72];
assign rx_data_o[73] = serdes_rxdata_i[73];
assign rx_data_o[74] = serdes_rxdata_i[74];
assign rx_data_o[75] = serdes_rxdata_i[75];
assign rx_data_o[76] = serdes_rxdata_i[76];
assign rx_data_o[77] = serdes_rxdata_i[77];
assign rx_data_o[78] = serdes_rxdata_i[78];
assign rx_data_o[79] = serdes_rxdata_i[79];
assign rx_data_o[80] = serdes_rxdata_i[80];
assign rx_data_o[81] = serdes_rxdata_i[81];
assign rx_data_o[82] = serdes_rxdata_i[82];
assign rx_data_o[83] = serdes_rxdata_i[83];
assign rx_data_o[84] = serdes_rxdata_i[84];
assign rx_data_o[85] = serdes_rxdata_i[85];
assign rx_data_o[86] = serdes_rxdata_i[86];
assign rx_data_o[87] = serdes_rxdata_i[87];
assign drp_clk_o = drp_clk_i;
assign drp_ready_o = drp_ready_i;
assign drp_rdvld_o = drp_rdvld_i;
assign drp_rddata_o[0] = drp_rddata_i[0];
assign drp_rddata_o[1] = drp_rddata_i[1];
assign drp_rddata_o[2] = drp_rddata_i[2];
assign drp_rddata_o[3] = drp_rddata_i[3];
assign drp_rddata_o[4] = drp_rddata_i[4];
assign drp_rddata_o[5] = drp_rddata_i[5];
assign drp_rddata_o[6] = drp_rddata_i[6];
assign drp_rddata_o[7] = drp_rddata_i[7];
assign drp_rddata_o[8] = drp_rddata_i[8];
assign drp_rddata_o[9] = drp_rddata_i[9];
assign drp_rddata_o[10] = drp_rddata_i[10];
assign drp_rddata_o[11] = drp_rddata_i[11];
assign drp_rddata_o[12] = drp_rddata_i[12];
assign drp_rddata_o[13] = drp_rddata_i[13];
assign drp_rddata_o[14] = drp_rddata_i[14];
assign drp_rddata_o[15] = drp_rddata_i[15];
assign drp_rddata_o[16] = drp_rddata_i[16];
assign drp_rddata_o[17] = drp_rddata_i[17];
assign drp_rddata_o[18] = drp_rddata_i[18];
assign drp_rddata_o[19] = drp_rddata_i[19];
assign drp_rddata_o[20] = drp_rddata_i[20];
assign drp_rddata_o[21] = drp_rddata_i[21];
assign drp_rddata_o[22] = drp_rddata_i[22];
assign drp_rddata_o[23] = drp_rddata_i[23];
assign drp_rddata_o[24] = drp_rddata_i[24];
assign drp_rddata_o[25] = drp_rddata_i[25];
assign drp_rddata_o[26] = drp_rddata_i[26];
assign drp_rddata_o[27] = drp_rddata_i[27];
assign drp_rddata_o[28] = drp_rddata_i[28];
assign drp_rddata_o[29] = drp_rddata_i[29];
assign drp_rddata_o[30] = drp_rddata_i[30];
assign drp_rddata_o[31] = drp_rddata_i[31];
assign drp_resp_o = drp_resp_i;
assign drp_addr_o[0] = drp_addr_i[0];
assign drp_addr_o[1] = drp_addr_i[1];
assign drp_addr_o[2] = drp_addr_i[2];
assign drp_addr_o[3] = drp_addr_i[3];
assign drp_addr_o[4] = drp_addr_i[4];
assign drp_addr_o[5] = drp_addr_i[5];
assign drp_addr_o[6] = drp_addr_i[6];
assign drp_addr_o[7] = drp_addr_i[7];
assign drp_addr_o[8] = drp_addr_i[8];
assign drp_addr_o[9] = drp_addr_i[9];
assign drp_addr_o[10] = drp_addr_i[10];
assign drp_addr_o[11] = drp_addr_i[11];
assign drp_addr_o[12] = drp_addr_i[12];
assign drp_addr_o[13] = drp_addr_i[13];
assign drp_addr_o[14] = drp_addr_i[14];
assign drp_addr_o[15] = drp_addr_i[15];
assign drp_addr_o[16] = drp_addr_i[16];
assign drp_addr_o[17] = drp_addr_i[17];
assign drp_addr_o[18] = drp_addr_i[18];
assign drp_addr_o[19] = drp_addr_i[19];
assign drp_addr_o[20] = drp_addr_i[20];
assign drp_addr_o[21] = drp_addr_i[21];
assign drp_addr_o[22] = drp_addr_i[22];
assign drp_addr_o[23] = drp_addr_i[23];
assign drp_wren_o = drp_wren_i;
assign drp_wrdata_o[0] = drp_wrdata_i[0];
assign drp_wrdata_o[1] = drp_wrdata_i[1];
assign drp_wrdata_o[2] = drp_wrdata_i[2];
assign drp_wrdata_o[3] = drp_wrdata_i[3];
assign drp_wrdata_o[4] = drp_wrdata_i[4];
assign drp_wrdata_o[5] = drp_wrdata_i[5];
assign drp_wrdata_o[6] = drp_wrdata_i[6];
assign drp_wrdata_o[7] = drp_wrdata_i[7];
assign drp_wrdata_o[8] = drp_wrdata_i[8];
assign drp_wrdata_o[9] = drp_wrdata_i[9];
assign drp_wrdata_o[10] = drp_wrdata_i[10];
assign drp_wrdata_o[11] = drp_wrdata_i[11];
assign drp_wrdata_o[12] = drp_wrdata_i[12];
assign drp_wrdata_o[13] = drp_wrdata_i[13];
assign drp_wrdata_o[14] = drp_wrdata_i[14];
assign drp_wrdata_o[15] = drp_wrdata_i[15];
assign drp_wrdata_o[16] = drp_wrdata_i[16];
assign drp_wrdata_o[17] = drp_wrdata_i[17];
assign drp_wrdata_o[18] = drp_wrdata_i[18];
assign drp_wrdata_o[19] = drp_wrdata_i[19];
assign drp_wrdata_o[20] = drp_wrdata_i[20];
assign drp_wrdata_o[21] = drp_wrdata_i[21];
assign drp_wrdata_o[22] = drp_wrdata_i[22];
assign drp_wrdata_o[23] = drp_wrdata_i[23];
assign drp_wrdata_o[24] = drp_wrdata_i[24];
assign drp_wrdata_o[25] = drp_wrdata_i[25];
assign drp_wrdata_o[26] = drp_wrdata_i[26];
assign drp_wrdata_o[27] = drp_wrdata_i[27];
assign drp_wrdata_o[28] = drp_wrdata_i[28];
assign drp_wrdata_o[29] = drp_wrdata_i[29];
assign drp_wrdata_o[30] = drp_wrdata_i[30];
assign drp_wrdata_o[31] = drp_wrdata_i[31];
assign drp_strb_o[0] = drp_strb_i[0];
assign drp_strb_o[1] = drp_strb_i[1];
assign drp_strb_o[2] = drp_strb_i[2];
assign drp_strb_o[3] = drp_strb_i[3];
assign drp_strb_o[4] = drp_strb_i[4];
assign drp_strb_o[5] = drp_strb_i[5];
assign drp_strb_o[6] = drp_strb_i[6];
assign drp_strb_o[7] = drp_strb_i[7];
assign drp_rden_o = drp_rden_i;
endmodule /* SDI_PHY_Top */
