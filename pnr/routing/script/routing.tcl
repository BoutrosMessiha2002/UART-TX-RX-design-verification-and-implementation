set design UART_top


set design_lib_path /home/ICer/UART/pnr/setup/script
open_block $design_lib_path/${design}.dlib:${design}_cts.design
copy_block -from_block ${design}.dlib:${design}_cts.design -to_block ${design}_rt
current_block ${design}_rt.design

route_global
route_track
route_detail

set FillerCells " */SHFILL1*"
create_stdcell_fillers -lib_cells $FillerCells

connect_pg_net -net "VDD" [get_pins -hierarchical "*/VDD*"]
connect_pg_net -net "VSS" [get_pins -hierarchical "*/VSS"]
check_pg_drc
check_routes -drc true
check_legality

report_timing -max_paths 20 -delay_type max > ../report/timing_setup.rpt
report_timing -max_paths 20 -delay_type min > ../report/timing_hold.rpt

check_pg_drc

write_verilog  ./${design}_routing_Netlist.v


write_sdc -output ./${design}_routing_SDC.sdc


write_parasitics -format SPEF -output ./${design}_Routing_Spef.spef


write_def ../output/${design}_Routing_def.def




write_gds \
-view design \
-lib_cell_view frame \
-output_pin all \
-fill include \
-exclude_empty_block \
-long_names \
-keep_data_type \
../../gds/${design}.gds

save_block

