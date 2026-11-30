## Constraint buat generate bitstream pakai seven_seg_driver (Prosedur 1 Jobsheet 14)
## Pin mapping sesuai Basys 3 Master XDC standar

## Clock 100 MHz
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} [get_ports clk]

## Data input, pakai 16 switch (sw[15:0])
set_property PACKAGE_PIN V17 [get_ports {data[0]}]
set_property PACKAGE_PIN V16 [get_ports {data[1]}]
set_property PACKAGE_PIN W16 [get_ports {data[2]}]
set_property PACKAGE_PIN W17 [get_ports {data[3]}]
set_property PACKAGE_PIN W15 [get_ports {data[4]}]
set_property PACKAGE_PIN V15 [get_ports {data[5]}]
set_property PACKAGE_PIN W14 [get_ports {data[6]}]
set_property PACKAGE_PIN W13 [get_ports {data[7]}]
set_property PACKAGE_PIN V2  [get_ports {data[8]}]
set_property PACKAGE_PIN T3  [get_ports {data[9]}]
set_property PACKAGE_PIN T2  [get_ports {data[10]}]
set_property PACKAGE_PIN R3  [get_ports {data[11]}]
set_property PACKAGE_PIN W2  [get_ports {data[12]}]
set_property PACKAGE_PIN U1  [get_ports {data[13]}]
set_property PACKAGE_PIN T1  [get_ports {data[14]}]
set_property PACKAGE_PIN R2  [get_ports {data[15]}]
set_property IOSTANDARD LVCMOS33 [get_ports {data[*]}]

## Seven-segment seg[6:0] = g f e d c b a, sesuai Tabel 5.1 Jobsheet 5
set_property PACKAGE_PIN W7 [get_ports {seg[0]}]
set_property PACKAGE_PIN W6 [get_ports {seg[1]}]
set_property PACKAGE_PIN U8 [get_ports {seg[2]}]
set_property PACKAGE_PIN V8 [get_ports {seg[3]}]
set_property PACKAGE_PIN U5 [get_ports {seg[4]}]
set_property PACKAGE_PIN V5 [get_ports {seg[5]}]
set_property PACKAGE_PIN U7 [get_ports {seg[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[*]}]

set_property PACKAGE_PIN V7 [get_ports dp]
set_property IOSTANDARD LVCMOS33 [get_ports dp]

## Anode an[3:0]
set_property PACKAGE_PIN U2 [get_ports {an[0]}]
set_property PACKAGE_PIN U4 [get_ports {an[1]}]
set_property PACKAGE_PIN V4 [get_ports {an[2]}]
set_property PACKAGE_PIN W4 [get_ports {an[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[*]}]
