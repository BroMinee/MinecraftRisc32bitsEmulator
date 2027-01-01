# 6 instructions, from pc 15304 to 15324
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x14, 268304384
data modify storage computer:cpu x14 set value 268304384
# lw x13, 772(x14)
data modify storage computer:cpu pc set value 15308
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},772]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:772}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x15, x10, 0
data modify storage computer:cpu x15 set from storage computer:cpu x10
# lw x10, 4(x10)
data modify storage computer:cpu pc set value 15316
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x10",imm:4}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# sub x10, x13, x10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x13",b:"x10"}
data modify storage computer:cpu x10 set from storage computer:alu result
# bge x10, x0, 16
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 15328
execute unless score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 15340
return 1
