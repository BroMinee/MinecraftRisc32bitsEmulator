# 8 instructions, from pc 256 to 284
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# fnmadd f21, f0, f1, f2
data modify storage computer:cpu f21 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}}
execute if data storage computer:cpu {f21:0.0f} run function computer:instruction/fast/float_slow {op:"fnmadd",a:"f0",b:"f1",c:"f2",rd:"f21"}
execute if score error stats matches 1.. run return 1
# lui x1, 1082130432
data modify storage computer:cpu x1 set value 1082130432
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 264
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1077936128
data modify storage computer:cpu x2 set value 1077936128
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 272
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, -1051721728
data modify storage computer:cpu x1 set value -1051721728
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 280
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fnmadd f20, f0, f1, f2
data modify storage computer:cpu pc set value 284
data modify storage computer:cpu f20 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}}
execute if data storage computer:cpu {f20:0.0f} run function computer:instruction/fast/float_slow {op:"fnmadd",a:"f0",b:"f1",c:"f2",rd:"f20"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 288
return 1
