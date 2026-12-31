# 4 instructions, from pc 212 to 224
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lw x1, 316(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},316]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:316}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x10, x0, 0
data modify storage computer:cpu x10 set value 0
# addi x2, x2, 320
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},320]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:320}
data modify storage computer:cpu x2 set from storage computer:alu result
# jalr x0, 0(x1)
data modify storage computer:cpu pc set value 224
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set from storage computer:alu result
execute if data storage computer:alu {result: 0} run scoreboard players set done stats 1
return 1
