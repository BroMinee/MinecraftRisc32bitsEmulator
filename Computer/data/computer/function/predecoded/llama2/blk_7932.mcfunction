# 4 instructions, from pc 7932 to 7944
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x11, 12288
data modify storage computer:cpu x11 set value 12288
# flw f14, 144(x11)
data modify storage computer:cpu pc set value 7936
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},144]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:144}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# feq.s x15, f10, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/feq.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 184
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 7948
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 8128
return 1
