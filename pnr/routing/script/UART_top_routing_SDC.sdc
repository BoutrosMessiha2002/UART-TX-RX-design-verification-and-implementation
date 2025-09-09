################################################################################
#
# Design name:  UART_top_rt
#
# Created by icc2 write_sdc on Sat Aug 30 07:06:11 2025
#
################################################################################

set sdc_version 2.1
set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 1e-06
# power_unit              : 1e-12
################################################################################


# Mode: default
# Corner: default
# Scenario: default

# /home/ICer/UART/pnr/setup/script/setup.tcl, line 12
set_case_analysis 0 [get_ports {test_mode}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 43
create_clock -name fun_tx_clk -period 20 -waveform {0 10} [get_ports \
    {fun_tx_clk}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 45
create_clock -name fun_rx_clk -period 10 -waveform {0 5} [get_ports \
    {fun_rx_clk}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 47
create_clock -name scan_clk -period 300 -waveform {0 150} [get_ports {scan_clk}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 75
set_clock_groups -name fun_tx_clk_1 -asynchronous -group [get_clocks \
    {fun_tx_clk}] -group [get_clocks {fun_rx_clk}]
set_propagated_clock [get_clocks {fun_tx_clk}]
set_propagated_clock [get_clocks {fun_rx_clk}]
set_propagated_clock [get_clocks {scan_clk}]
set_load -pin_load 1.5 [get_ports {TX_OUT_S}]
set_load -pin_load 1.5 [get_ports {TX_OUT_V}]
set_load -pin_load 1.5 [get_ports {RX_OUT_P[7]}]
set_load -pin_load 1.5 [get_ports {RX_OUT_P[6]}]
set_load -pin_load 1.5 [get_ports {RX_OUT_P[5]}]
set_load -pin_load 1.5 [get_ports {RX_OUT_P[4]}]
set_load -pin_load 1.5 [get_ports {RX_OUT_P[3]}]
set_load -pin_load 1.5 [get_ports {RX_OUT_P[2]}]
set_load -pin_load 1.5 [get_ports {RX_OUT_P[1]}]
set_load -pin_load 1.5 [get_ports {RX_OUT_P[0]}]
set_load -pin_load 1.5 [get_ports {RX_OUT_V}]
set_load -pin_load 1.5 [get_ports {scan_out_0}]
set_load -pin_load 1.5 [get_ports {scan_out_1}]
set_load -pin_load 1.5 [get_ports {scan_out_2}]
# Set latency for io paths.
# -origin user
set_clock_latency -min 0.44138 [get_clocks {fun_tx_clk}]
# -origin user
set_clock_latency -max 0.454617 [get_clocks {fun_tx_clk}]
# -origin user
set_clock_latency -min 0.458488 [get_clocks {fun_rx_clk}]
# -origin user
set_clock_latency -max 0.474167 [get_clocks {fun_rx_clk}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {fun_rx_clk}]
set_propagated_clock  [get_ports {fun_tx_clk}]
set_clock_uncertainty 0.3 [get_clocks {fun_tx_clk}]
set_clock_uncertainty 0.1 [get_clocks {fun_rx_clk}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 12
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[7]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 13
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[6]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 14
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[5]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 15
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[4]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 16
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[3]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 17
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[2]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 18
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[1]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 19
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_P[0]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 20
set_driving_cell -lib_cell NBUFFX4 [get_ports {TX_IN_V}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 21
set_driving_cell -lib_cell NBUFFX4 [get_ports {RX_IN_S}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 22
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[5]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 23
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[4]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 24
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[3]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 25
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[2]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 26
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[1]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 27
set_driving_cell -lib_cell NBUFFX4 [get_ports {prescale[0]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 48
set_input_delay -clock [get_clocks {fun_tx_clk}] -max 0.2 [get_ports \
    {TX_IN_P[7]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 49
set_input_delay -clock [get_clocks {fun_tx_clk}] -max 0.2 [get_ports \
    {TX_IN_P[6]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 50
set_input_delay -clock [get_clocks {fun_tx_clk}] -max 0.2 [get_ports \
    {TX_IN_P[5]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 51
set_input_delay -clock [get_clocks {fun_tx_clk}] -max 0.2 [get_ports \
    {TX_IN_P[4]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 52
set_input_delay -clock [get_clocks {fun_tx_clk}] -max 0.2 [get_ports \
    {TX_IN_P[3]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 53
set_input_delay -clock [get_clocks {fun_tx_clk}] -max 0.2 [get_ports \
    {TX_IN_P[2]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 54
set_input_delay -clock [get_clocks {fun_tx_clk}] -max 0.2 [get_ports \
    {TX_IN_P[1]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 55
set_input_delay -clock [get_clocks {fun_tx_clk}] -max 0.2 [get_ports \
    {TX_IN_P[0]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 56
set_input_delay -clock [get_clocks {fun_tx_clk}] -max 0.2 [get_ports {TX_IN_V}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 57
set_input_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports {RX_IN_S}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 58
set_input_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {prescale[5]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 59
set_input_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {prescale[4]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 60
set_input_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {prescale[3]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 61
set_input_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {prescale[2]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 62
set_input_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {prescale[1]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 63
set_input_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {prescale[0]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 64
set_output_delay -clock [get_clocks {fun_tx_clk}] -max 0.3 [get_ports \
    {TX_OUT_S}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 65
set_output_delay -clock [get_clocks {fun_tx_clk}] -max 0.3 [get_ports \
    {TX_OUT_V}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 66
set_output_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {RX_OUT_P[7]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 67
set_output_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {RX_OUT_P[6]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 68
set_output_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {RX_OUT_P[5]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 69
set_output_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {RX_OUT_P[4]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 70
set_output_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {RX_OUT_P[3]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 71
set_output_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {RX_OUT_P[2]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 72
set_output_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {RX_OUT_P[1]}]
# /home/ICer/UART/dft/output/UART_top.sdc, line 73
set_output_delay -clock [get_clocks {fun_rx_clk}] -max 0.1 [get_ports \
    {RX_OUT_P[0]}]
set_max_transition 2 [current_design]
set_max_transition 0.1 [get_clocks {fun_tx_clk}] -clock_path
set_max_transition 0.1 [get_clocks {fun_rx_clk}] -clock_path
set_max_transition 0.1 [get_clocks {scan_clk}] -clock_path
set_max_capacitance 5 [current_design]
