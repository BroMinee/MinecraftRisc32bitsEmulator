# Run the loaded program until it ends (done), fails (error) or reaches 500000 cycles
# Input:  RAM and CPU state set by a program loader (computer:program/<name>/load)
# Output: None
# Update: CPU state, RAM
scoreboard players set _n_cycles Time 500001
scoreboard players operation _n_cycles Time -= cycle stats
function computer:cycle/__internal/do_n_cycles_loop
