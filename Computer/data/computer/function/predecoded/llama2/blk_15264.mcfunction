# 5 instructions, from pc 15264 to 15280
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x15, 268304384
data modify storage computer:cpu x15 set value 268304384
# lw x14, 4(x10)
data modify storage computer:cpu pc set value 15268
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x10",imm:4}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lw x10, 772(x15)
data modify storage computer:cpu pc set value 15272
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},772]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:772}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# sub x10, x10, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x10",b:"x14"}
data modify storage computer:cpu x10 set from storage computer:alu result
# blt x10, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 15284
execute if score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 15288
return 1
