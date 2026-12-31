# 6 instructions, from pc 5688 to 5708
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f15, 1764(x15)
data modify storage computer:cpu pc set value 5692
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1764]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1764}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmv.w.x f14, x0
data modify storage computer:cpu pc set value 5696
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmul.s f15, f11, f15
data modify storage computer:cpu pc set value 5700
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f11",b:"f15",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x15, f14, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, 444
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 5712
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 6152
return 1
