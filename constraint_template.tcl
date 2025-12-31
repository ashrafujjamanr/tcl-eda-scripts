# Usage: tclsh constraint_template.tcl clk_main 5.0

set clock_name [lindex $argv 0]
set period     [lindex $argv 1]

if {$clock_name eq "" || $period eq ""} {
    puts "Usage: tclsh constraint_template.tcl <clock_name> <period_ns>"
    exit
}

puts "Generated Constraint:"
puts "create_clock -name $clock_name -period $period \[get_ports $clock_name]"
