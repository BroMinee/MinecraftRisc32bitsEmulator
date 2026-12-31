# 5 instructions, from pc 11664 to 11680
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lbu x13, 1(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x15, x0, 3
data modify storage computer:cpu x15 set value 3
# addi x28, x14, 0
data modify storage computer:cpu x28 set from storage computer:cpu x14
# sb x13, 1(x10)
data modify storage computer:cpu pc set value 11676
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x10",imm:1}
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:11680,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:11680,rest:1}
# bne x17, x15, 16
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 11684
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 11696
return 1
