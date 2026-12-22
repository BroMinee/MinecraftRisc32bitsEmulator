# public void step() {
# if (halted || error) return;
execute if score error stats matches 1.. run return 0
execute if score done stats matches 1.. run return 0

# Stdin check: if control register (0x0FFE0600 = ram_268305920) is 1, show dialog and block CPU
execute store result score _stdin_ctrl alu run data get storage computer:ram_268305920 value
execute if score _stdin_ctrl alu matches 1 run function computer:cycle/stdin/show_dialog with storage computer:memory
execute if score _stdin_ctrl alu matches 1 run return 0

function computer:cycle/input/write_keys_to_memory

# cycleCount = SafeAdderInt.add(cycleCount, 1);
scoreboard players add cycle stats 1

# Fast path: pre-decoded function computer:predecoded/<predecoded_prog>/pc_<pc>.
scoreboard players set _hit alu 0
execute if score predecoded alu matches 1 store success score _hit alu run function computer:cycle/run_predecoded with storage computer:cpu
execute if score _hit alu matches 1 run return run scoreboard players add pc_predecoded_hit alu 1

# Slow path: fetch + decode + dispatch
function computer:cycle/slow_path