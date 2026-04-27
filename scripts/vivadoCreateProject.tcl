set origin_dir [file dirname [file normalize [info script]]]

create_project -force vp "$origin_dir/sandbox/vp"

set_property part xc7a35tcpg236-1 [current_project]
set_property target_language VHDL [current_project]

add_files [glob "$origin_dir/vhdl/circuit/*.vhd"]
add_files [glob "$origin_dir/vhdl/toplevel/*.vhd"]
add_files -fileset constrs_1 "$origin_dir/xdc/vivadoConstraints.xdc"

update_compile_order -fileset sources_1

exit