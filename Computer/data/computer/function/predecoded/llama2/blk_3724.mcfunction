# 4 instructions, from pc 3724 to 3736
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x10, x11, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:1}
data modify storage computer:cpu x10 set from storage computer:alu result
# sw x0, 0(x29)
data modify storage computer:cpu pc set value 3728
data modify storage computer:cpu _mem_addr set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3732,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3732,rest:2}
# addi x11, x11, 2
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},2]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:2}
data modify storage computer:cpu x11 set from storage computer:alu result
# blt x10, x25, -24
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 3740
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3712
return 1
