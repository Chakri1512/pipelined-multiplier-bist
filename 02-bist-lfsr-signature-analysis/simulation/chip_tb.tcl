# Add all signals in the testbench
add wave -divider "Clock and Reset"
add wave sim:/chip_tb/clk
add wave sim:/chip_tb/reset

add wave -divider "Test Mode"
add wave sim:/chip_tb/testmode

add wave -divider "Inputs"
add wave sim:/chip_tb/a
add wave sim:/chip_tb/b

add wave -divider "Outputs"
add wave sim:/chip_tb/result
add wave sim:/chip_tb/fail

add wave -divider "Chip Internal Signals"
add wave sim:/chip_tb/dut/mode_a
add wave sim:/chip_tb/dut/mode_b
add wave sim:/chip_tb/dut/mult_result

add wave -divider "Multmode Signals"
add wave sim:/chip_tb/dut/mode/a_in
add wave sim:/chip_tb/dut/mode/b_in
add wave sim:/chip_tb/dut/mode/a_out
add wave sim:/chip_tb/dut/mode/b_out

add wave -divider "Validate Signals"
add wave sim:/chip_tb/dut/val/result
add wave sim:/chip_tb/dut/val/fail

# Run simulation for the required time
run -all
