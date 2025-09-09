`include "RX_data_sampling.v"
`include "RX_deserializer.v"
`include "RX_edge_bit_counter.v"
`include "RX_FSM.v"
`include "RX_parity_check.v"
`include "RX_start_check.v"
`include "RX_stop_check.v"
`include "RX_top.v"
`include "TX_FSM.v"
`include "TX_MUX.v"
`include "TX_Parity_calc.v"
`include "TX_Serializer.v"
`include "TX_top.v"
`include "mux2to1.v"

module UART_top(
  input fun_tx_clk,fun_rx_clk,scan_clk,test_mode,fun_rst,scan_rst,
  input [7:0] TX_IN_P,
  input TX_IN_V,
  input RX_IN_S,
  input [5:0] prescale,
  output TX_OUT_S,
  output TX_OUT_V,
  output [7:0] RX_OUT_P,
  output RX_OUT_V
  );
  wire PAR_EN;
  wire PAR_TYP;
  wire TX_CLK,RX_CLK,RST;
mux2to1 TX_clk_mux(
.A(fun_tx_clk),
.B(scan_clk),
.sel(test_mode),
.out(TX_CLK));

mux2to1 RX_clk_mux(
.A(fun_rx_clk),
.B(scan_clk),
.sel(test_mode),
.out(RX_CLK));

mux2to1 rst_mux(
.A(fun_rst),
.B(scan_rst),
.sel(test_mode),
.out(RST));

  UART_TX_top U_UART_TX(
  .CLK(TX_CLK),
  .P_DATA(TX_IN_P),
  .Data_Valid(TX_IN_V),
  .RST(RST),
  .PAR_EN(PAR_EN),
  .TX_OUT(TX_OUT_S),
  .busy(TX_OUT_V),
  .PAR_TYP(PAR_TYP)
  );
  
  UART_RX_top U_UART_RX(
  .CLK(RX_CLK),
  .RST(RST),
  .PAR_EN(PAR_EN),
  .PAR_TYP(PAR_TYP),
  .prescale(prescale),
  .RX_IN(RX_IN_S),
  .P_DATA(RX_OUT_P),
  .data_valid(RX_OUT_V)
  );
  
endmodule
