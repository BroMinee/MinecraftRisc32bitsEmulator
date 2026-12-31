# 8 instructions, from pc 632 to 660
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# fadd.s f13, f13, f13
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f13",b:"f13",c:"f13",rd:"f13"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fsub.s f12, f12, f11
data modify storage computer:cpu pc set value 636
data modify storage computer:alu result set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f11"}}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f12",b:"f11",c:"f11",rd:"f12"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# fmadd f15, f15, f13, f26
data modify storage computer:cpu pc set value 640
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f26"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f15",b:"f13",c:"f26",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fadd.s f12, f12, f14
data modify storage computer:cpu pc set value 644
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f12",b:"f14",c:"f14",rd:"f12"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# fmul.s f15, f15, f15
data modify storage computer:cpu pc set value 648
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f15",b:"f15",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmadd f12, f12, f12, f15
data modify storage computer:cpu pc set value 652
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f12"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f12",b:"f12",c:"f15",rd:"f12"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# flt.s x15, f24, f12
data modify storage computer:cpu rs1_val set from storage computer:cpu f24
data modify storage computer:cpu rs2_val set from storage computer:cpu f12
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, -436
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 664
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 224
return 1
