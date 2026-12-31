# 3 instructions, from pc 3904 to 3912
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flw f29, 1428(x30)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},1428]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x30",imm:1428}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# flt.s x29, f15, f29
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
# beq x29, x0, -1932
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 3916
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1980
return 1
