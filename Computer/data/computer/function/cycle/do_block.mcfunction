# Run the pre-decoded basic block at PC, or a single instruction (do_cycle) when there is none
# or when fewer than its instructions are left in _n_cycles
# Input:  computer:cpu pc, _n_cycles Time
# Output: None
# Update: _n_cycles Time and cycle stats (one per instruction run), whatever the instructions update

# Stdin check: if control register (0x0FFE0600 = ram_268305920) is 1, show dialog and stop this tick
execute store result score _stdin_ctrl alu run data get storage computer:ram_268305920 value
execute if score _stdin_ctrl alu matches 1 run function computer:cycle/stdin/show_dialog with storage computer:memory
execute if score _stdin_ctrl alu matches 1 run return run scoreboard players set _n_cycles Time 0

# Fast path: computer:predecoded/<predecoded_prog>/blk_<pc> (updates _n_cycles, cycle and pc_predecoded_hit itself)
scoreboard players set _hit alu 0
execute if score predecoded alu matches 1 store success score _hit alu run function computer:cycle/run_block with storage computer:cpu
execute if score _hit alu matches 1 run return 1

# One instruction
scoreboard players remove _n_cycles Time 1
function computer:cycle/do_cycle
