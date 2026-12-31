# 6 instructions, from pc 5156 to 5176
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# flw f13, 0(x14)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# flw f14, 152(x11)
data modify storage computer:cpu pc set value 5160
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},152]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:152}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fsgnj.s f15, f10, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fsgnj.s
data modify storage computer:cpu f15 set from storage computer:alu result
# fsub.s f13, f13, f12
data modify storage computer:cpu pc set value 5168
data modify storage computer:alu result set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f13",b:"f12",c:"f12",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# flt.s x15, f14, f13
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, -36
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 5180
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5140
return 1
