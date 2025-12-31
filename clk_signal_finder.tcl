set filename [lindex $argv 0]

if {$filename eq ""} {
    puts "Usage: tclsh clk_signal_finder.tcl <verilog_file>"
    exit
}

set fp [open $filename r]
set content [split [read $fp] "\n"]
close $fp

puts "Clock / Reset Signal Finder"
puts "---------------------------------"

foreach line $content {
    if {[regexp {clk} $line]} {
        puts "Clock signal found:  $line"
    }
    if {[regexp {rst|reset} $line]} {
        puts "Reset signal found:  $line"
    }
}
