# 6 instructions, from pc 424 to 444
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x23, 268304384
data modify storage computer:cpu x23 set value 268304384
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# lbu x15, -1096(x15)
data modify storage computer:cpu pc set value 432
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-1096]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:-1096}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x14, 768(x23)
data modify storage computer:cpu pc set value 436
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},768]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x23",imm:768}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x23, x23, 768
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},768]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x23",imm:768}
data modify storage computer:cpu x23 set from storage computer:alu result
# bne x15, x0, 2100
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 448
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2544
return 1
