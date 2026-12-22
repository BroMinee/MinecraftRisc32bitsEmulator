# Run the loaded program until it ends (done), fails (error) or reaches 500000 cycles
# Input:  RAM and CPU state set by a program loader (computer:program/<name>/load)
# Output: None
# Update: CPU state, RAM
execute unless score error stats matches 1 run execute unless score done stats matches 1 run execute if score cycle stats matches ..500000 run function computer:cycle/do_cycle
execute unless score error stats matches 1 run execute unless score done stats matches 1 run execute if score cycle stats matches ..500000 run function computer:cycle/run_until_end
