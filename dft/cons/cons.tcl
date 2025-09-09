create_clock -name scan_clk -period 300 -waveform {0 150} [get_ports scan_clk]
set_load 1.5 [all_outputs]
set_case_analysis 1 [get_ports test_mode]
set_dont_touch_network [get_clocks scan_clk]
