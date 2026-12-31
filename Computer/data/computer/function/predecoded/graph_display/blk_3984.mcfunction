# 4 instructions, from pc 3984 to 3996
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x29, 8192
data modify storage computer:cpu x29 set value 8192
# flw f14, 1456(x29)
data modify storage computer:cpu pc set value 3988
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},1456]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x29",imm:1456}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flt.s x29, f15, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
# beq x29, x0, -1768
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 4000
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2228
return 1
