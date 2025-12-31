# TCL EDA Automation Scripts

This project contains small TCL utilities that simulate real EDA / backend automation workflows.

Scripts Included

1) clk_signal_finder.tcl
   Searches a Verilog file and prints clock and reset signal lines.

2) constraint_template.tcl
   Generates clock constraint templates (SDC-style) from user input.

3) rename_signals.tcl
   Simple batch renaming utility for netlist signal names.

These scripts demonstrate workflow automation, log parsing, and design processing skills relevant to ASIC / SoC backend and Physical Design environments.

## Run Examples
tclsh clk_signal_finder.tcl sample_netlist.v
tclsh constraint_template.tcl clk_main 5.0
tclsh rename_signals.tcl sample_netlist.v output_netlist.v
