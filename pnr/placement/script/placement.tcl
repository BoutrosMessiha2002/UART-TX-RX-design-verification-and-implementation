set design UART_top


set design_lib_path /home/ICer/UART/pnr/setup/script
open_block $design_lib_path/${design}.dlib:${design}_pp.design
copy_block -from_block ${design}.dlib:${design}_pp.design -to_block ${design}_pl
current_block ${design}_pl.design

read_def ../../../dft/output/${design}.def

create_placement -effort high -timing_driven -congestion -congestion_effort high
legalize_placement -incremental


report_timing -max_paths 20 -delay_type max > ../report/timing_setup.rpt
report_timing -max_paths 20 -delay_type min > ../report/timing_hold.rpt
