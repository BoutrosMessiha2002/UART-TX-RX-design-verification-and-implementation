lappend search_path "/home/ICer/Downloads/Lib/synopsys/models"
set lib "saed90nm_max.db"
set_app_var target_library $lib
set_app_var link_library "* $lib"

sh rm -rf work
sh mkdir -p work
define_design_lib work -path ./work

set top UART_top
 
analyze -format verilog -lib work ../../rtl/${top}.v 
elaborate ${top} -lib work
current_design

check_design

source ../cons/cons.tcl


link

compile -map_effort high
compile -top

report_timing -delay_type max -max_paths 20 > ../report/timing_setup.rpt
report_timing -delay_type min -max_paths 20 > ../report/timing_hold.rpt
report_area > ../report/area.rpt
report_power > ../report/power.rpt

write_sdc ../output/${top}.sdc
write -format verilog -hierarchy -output ../output/${top}.v
write -format ddc -hierarchy -output ../output/${top}.ddc
