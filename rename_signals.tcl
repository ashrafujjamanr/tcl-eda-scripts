# Usage: tclsh rename_signals.tcl sample_netlist.v renamed_netlist.v

set infile  [lindex $argv 0]
set outfile [lindex $argv 1]

if {$infile eq "" || $outfile eq ""} {
    puts "Usage: tclsh rename_signals.tcl <input_v> <output_v>"
    exit
}

set fp_in  [open $infile r]
set data [read $fp_in]
close $fp_in

# Example rename rule: append _buf to temp signals
set new_data [string map {"temp_reg" "temp_reg_buf"} $data]

set fp_out [open $outfile w]
puts $fp_out $new_data
close $fp_out

puts "Renamed signals written to: $outfile"
