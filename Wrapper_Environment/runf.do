vlib work
vlog -f src_files.list   +cover -covercells +define+SIM
vsim -voptargs=+acc work.SPI_wrapper_top  -cover -classdebug -uvmcontrol=all
do wave.do
coverage save SPI_wrapper_top.ucdb -onexit 
write format wave wave.do
coverage exclude -src RAM.v -line 27 -code s
coverage exclude -src RAM.v -line 27 -code b
coverage exclude -src SPI_slave.sv -line 37 -code b
coverage exclude -src SPI_slave.sv -line 38 -code s
coverage exclude -src SPI_slave.sv -line 80 -code b
run -all
quit -sim 
vcover report SPI_wrapper_top.ucdb -details -annotate -all -output coverage_report.txt