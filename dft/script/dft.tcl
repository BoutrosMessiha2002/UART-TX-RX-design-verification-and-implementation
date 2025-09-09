lappend search_path "/home/ICer/Downloads/Lib/synopsys/models"
set lib "saed90nm_max.db"
set_app_var target_library $lib
set_app_var link_library "* $lib"

sh rm -rf work
sh mkdir -p work
define_design_lib work -path ./work

set top UART_top

read_ddc ../../synthesis/output/${top}.ddc
read_sdc ../../synthesis/output/${top}.sdc
link
current_design
check_design

set_scan_configuration -chain_count 3 -clock_mixing no_mix -style multiplexed_flip_flop
set_dft_signal -view existing_dft -type ScanClock -port [get_ports scan_clk] -timing {45 55}
set_dft_signal -view existing_dft -type Reset -port [get_ports scan_rst] -active_state 0
set_dft_signal -view existing_dft -type TestMode -port [get_ports test_mode] -active_state 1

create_port scan_en -direction in
for {set i 0} {$i<3} {incr i} {
create_port scan_in_$i -direction in
create_port scan_out_$i -direction out
set_dft_signal -view spec -type ScanDataIn -port [get_ports scan_in_$i]
set_dft_signal -view spec -type ScanDataOut -port [get_ports scan_out_$i]
}

set_dft_signal -view spec -type ScanEnable -port [get_ports scan_en] -active_state 1

create_test_protocol
set_dft_insertion_configuration -preserve_design_name true -synthesis_optimization false

source ../cons/cons.tcl

link
current_design
check_design

insert_dft
dft_drc -verbose


report_timing -max_paths 20 -delay_type max > ../report/dft_timing_setup.rpt
report_timing -max_paths 20 -delay_type min > ../report/dft_timing_hold.rpt
report_area > ../report/area.rpt
report_power > ../report/power.rpt
dft_drc -coverage_estimate > ../report/rpt_dft.drc_coverage


write_sdc ../output/${top}.sdc
write -format verilog -hierarchy -output ../output/${top}.v
write -format verilog -hierarchy -output ../output/${top}.ddc
write_scan_def -output ../output/${top}.def







