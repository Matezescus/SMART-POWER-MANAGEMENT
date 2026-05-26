
set_property -dict { PACKAGE_PIN L17   IOSTANDARD LVCMOS33 } [get_ports { clk_12mhz }];
set_property -dict { PACKAGE_PIN A18   IOSTANDARD LVCMOS33 } [get_ports { cpu_resetn }];


set_property -dict { PACKAGE_PIN M3    IOSTANDARD LVCMOS33 } [get_ports { pwm_to_driver }];

set_property PACKAGE_PIN G2 [get_ports vaux_p]
set_property PACKAGE_PIN H2 [get_ports vaux_n]