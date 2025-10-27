create_clock -add -name clk_pin -period 10.00 -waveform {0 5} [get_ports { clk }]
set_property -dict { PACKAGE_PIN E3 IOSTANDARD LVCMOS33 } [get_ports { clk }]

set_property -dict { PACKAGE_PIN C4   IOSTANDARD LVCMOS33 } [get_ports { RsRx }]; 
set_property -dict { PACKAGE_PIN D4   IOSTANDARD LVCMOS33 } [get_ports { RsTx }];
