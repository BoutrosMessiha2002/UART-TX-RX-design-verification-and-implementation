###################################################################

# Created by write_sdc on Sat Aug 30 06:50:02 2025

###################################################################
set sdc_version 2.1

set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA
set_max_transition 2 [current_design]
set_max_capacitance 5 [current_design]
set_max_fanout 10 [current_design]
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[7]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[6]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[5]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[4]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[3]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[2]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[1]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[0]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports TX_IN_V]
set_driving_cell -lib_cell NBUFFX4 [get_ports RX_IN_S]
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[5]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[4]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[3]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[2]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[1]}]
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[0]}]
create_clock [get_ports fun_tx_clk]  -period 20  -waveform {0 10}
set_clock_uncertainty 0.3  [get_clocks fun_tx_clk]
create_clock [get_ports fun_rx_clk]  -period 10  -waveform {0 5}
set_clock_uncertainty 0.1  [get_clocks fun_rx_clk]
set_input_delay -clock fun_tx_clk  -max 0.2  [get_ports {TX_IN_P[7]}]
set_input_delay -clock fun_tx_clk  -max 0.2  [get_ports {TX_IN_P[6]}]
set_input_delay -clock fun_tx_clk  -max 0.2  [get_ports {TX_IN_P[5]}]
set_input_delay -clock fun_tx_clk  -max 0.2  [get_ports {TX_IN_P[4]}]
set_input_delay -clock fun_tx_clk  -max 0.2  [get_ports {TX_IN_P[3]}]
set_input_delay -clock fun_tx_clk  -max 0.2  [get_ports {TX_IN_P[2]}]
set_input_delay -clock fun_tx_clk  -max 0.2  [get_ports {TX_IN_P[1]}]
set_input_delay -clock fun_tx_clk  -max 0.2  [get_ports {TX_IN_P[0]}]
set_input_delay -clock fun_tx_clk  -max 0.2  [get_ports TX_IN_V]
set_input_delay -clock fun_rx_clk  -max 0.1  [get_ports RX_IN_S]
set_input_delay -clock fun_rx_clk  -max 0.1  [get_ports {prescale[5]}]
set_input_delay -clock fun_rx_clk  -max 0.1  [get_ports {prescale[4]}]
set_input_delay -clock fun_rx_clk  -max 0.1  [get_ports {prescale[3]}]
set_input_delay -clock fun_rx_clk  -max 0.1  [get_ports {prescale[2]}]
set_input_delay -clock fun_rx_clk  -max 0.1  [get_ports {prescale[1]}]
set_input_delay -clock fun_rx_clk  -max 0.1  [get_ports {prescale[0]}]
set_output_delay -clock fun_tx_clk  -max 0.3  [get_ports TX_OUT_S]
set_output_delay -clock fun_tx_clk  -max 0.3  [get_ports TX_OUT_V]
set_output_delay -clock fun_rx_clk  -max 0.1  [get_ports {RX_OUT_P[7]}]
set_output_delay -clock fun_rx_clk  -max 0.1  [get_ports {RX_OUT_P[6]}]
set_output_delay -clock fun_rx_clk  -max 0.1  [get_ports {RX_OUT_P[5]}]
set_output_delay -clock fun_rx_clk  -max 0.1  [get_ports {RX_OUT_P[4]}]
set_output_delay -clock fun_rx_clk  -max 0.1  [get_ports {RX_OUT_P[3]}]
set_output_delay -clock fun_rx_clk  -max 0.1  [get_ports {RX_OUT_P[2]}]
set_output_delay -clock fun_rx_clk  -max 0.1  [get_ports {RX_OUT_P[1]}]
set_output_delay -clock fun_rx_clk  -max 0.1  [get_ports {RX_OUT_P[0]}]
set_clock_groups  -asynchronous -name fun_tx_clk_1  -group [get_clocks         \
fun_tx_clk] -group [get_clocks fun_rx_clk]
