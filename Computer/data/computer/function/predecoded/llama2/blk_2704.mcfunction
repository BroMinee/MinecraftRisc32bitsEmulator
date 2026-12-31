# 4 instructions, from pc 2704 to 2716
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# flw f13, 0(x14)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# flw f15, 156(x11)
data modify storage computer:cpu pc set value 2708
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},156]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:156}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x15, f13, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 888
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 2720
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3604
return 1
