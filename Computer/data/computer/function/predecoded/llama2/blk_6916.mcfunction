# 5 instructions, from pc 6916 to 6932
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f14, 152(x15)
data modify storage computer:cpu pc set value 6920
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},152]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:152}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fsgnj.s f15, f10, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fsgnj.s
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x15, f14, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 332
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 6936
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 7264
return 1
