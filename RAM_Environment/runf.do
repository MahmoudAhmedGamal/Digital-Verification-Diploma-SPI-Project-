vlib work
vlog -f src_files.list   +cover -covercells
vsim -voptargs=+acc work.RAM_top  -cover -classdebug -uvmcontrol=all
add wave /RAM_top/ram_if/*
add wave /RAM_read_only_sequence_pkg::RAM_read_only_sequence::body/#ublk#41103719#13/immed__20 /RAM_top/dut/inst/a_address_or_data_input /RAM_top/dut/inst/a_read_addr_followed_by_read_data /RAM_top/dut/inst/a_read_data_input /RAM_top/dut/inst/a_reset /RAM_top/dut/inst/a_write_addr_followed_by_write_data /RAM_write_only_sequence_pkg::RAM_write_only_sequence::body/#ublk#139155847#13/immed__19 /RAM_write_read_sequence_pkg::RAM_write_read_sequence::body/#ublk#134331895#13/immed__19
add wave -position insertpoint  \
{sim:/RAM_top/dut/din[9]} \
{sim:/RAM_top/dut/din[8]}
coverage exclude -src RAM.v -line 27 -code b
coverage exclude -src RAM.v -line 27 -code s
coverage save RAM_top.ucdb -onexit 
run -all
quit -sim
vcover report RAM_top.ucdb -details -annotate -all -output coverage_report.txt