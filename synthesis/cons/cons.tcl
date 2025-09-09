create_clock -name fun_tx_clk -period 20 -waveform {0 10} [get_ports fun_tx_clk]
create_clock -name fun_rx_clk -period 10 -waveform {0 5} [get_ports fun_rx_clk]
set_clock_uncertainty 0.3 [get_clocks fun_tx_clk]
set_clock_uncertainty 0.1 [get_clocks fun_rx_clk]

set_input_delay -clock fun_tx_clk -max 0.2 [get_ports {TX_IN_P TX_IN_V}]
set_output_delay -clock fun_tx_clk -max 0.3 [get_ports {TX_OUT_S TX_OUT_V}]

set_input_delay -clock fun_rx_clk -max 0.1 [get_ports {RX_IN_S prescale}]
set_output_delay -clock fun_rx_clk -max 0.1 [get_ports {RX_OUT_P RX_OUT_P}]
set_app_var compile_ultra_ungroup_dw false

set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P TX_IN_V RX_IN_S prescale}]
set_max_fanout 10 [current_design]
set_max_capacitance 5 [current_design]
set_max_transition 2 [current_design]

set_dont_touch_network [get_clocks {fun_tx_clk fun_rx_clk}]
set_clock_groups -asynchronous -group [get_clocks fun_tx_clk] -group [get_clocks fun_rx_clk]
