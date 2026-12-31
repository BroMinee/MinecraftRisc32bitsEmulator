# 10 instructions, from pc 2468 to 2504
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# lui x27, 8192
data modify storage computer:cpu x27 set value 8192
# flw f15, 1452(x27)
data modify storage computer:cpu pc set value 2472
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},1452]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x27",imm:1452}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# lui x27, 8192
data modify storage computer:cpu x27 set value 8192
# flw f31, 1436(x27)
data modify storage computer:cpu pc set value 2480
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},1436]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x27",imm:1436}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# fdiv.s f14, f30, f15
data modify storage computer:cpu pc set value 2484
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fcvt.w.s x27, f14
data modify storage computer:cpu pc set value 2488
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x27 set from storage computer:alu result
# fcvt.s.w f14, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f14 set from storage computer:alu result
# fnmsub f14, f14, f15, f30
data modify storage computer:cpu pc set value 2496
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
data modify storage computer:cpu rs3_val set from storage computer:cpu f30
function computer:instruction/fnmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flt.s x27, f31, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f31
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x27 set from storage computer:alu result
# beq x27, x0, 1556
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 2508
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4060
return 1
