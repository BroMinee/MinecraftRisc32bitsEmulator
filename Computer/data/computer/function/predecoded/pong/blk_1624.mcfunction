# 6 instructions, from pc 1624 to 1644
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# addi x15, x0, 126
data modify storage computer:cpu x15 set value 126
# sub x15, x15, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x15",b:"x11"}
data modify storage computer:cpu x15 set from storage computer:alu result
# slli x15, x15, 16
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":32768},"right":2},-2147483648]}]}
# srai x15, x15, 16
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":65536}
# sh x15, -1088(x18)
data modify storage computer:cpu pc set value 1640
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},-1088]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x18",imm:-1088}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1644,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1644,rest:1}
# blt x0, x14, -152
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1648
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1492
return 1
