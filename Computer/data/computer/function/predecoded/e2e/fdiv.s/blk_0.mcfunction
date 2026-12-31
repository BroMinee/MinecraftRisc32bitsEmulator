# 32 instructions, from pc 0 to 124
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# lui x1, 1086324736
data modify storage computer:cpu x1 set value 1086324736
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1077936128
data modify storage computer:cpu x2 set value 1077936128
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 12
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f31, f0, f1
data modify storage computer:cpu pc set value 16
data modify storage computer:cpu f31 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f31:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f31"}
execute if score error stats matches 1.. run return 1
# lui x1, 1065353216
data modify storage computer:cpu x1 set value 1065353216
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1065353216
data modify storage computer:cpu x2 set value 1065353216
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f30, f0, f1
data modify storage computer:cpu pc set value 36
data modify storage computer:cpu f30 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f30:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f30"}
execute if score error stats matches 1.. run return 1
# lui x1, -1082130432
data modify storage computer:cpu x1 set value -1082130432
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1073741824
data modify storage computer:cpu x2 set value 1073741824
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 52
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f29, f0, f1
data modify storage computer:cpu pc set value 56
data modify storage computer:cpu f29 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f29:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f29"}
execute if score error stats matches 1.. run return 1
# lui x1, -1061158912
data modify storage computer:cpu x1 set value -1061158912
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, -1069547520
data modify storage computer:cpu x2 set value -1069547520
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 72
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f28, f0, f1
data modify storage computer:cpu pc set value 76
data modify storage computer:cpu f28 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f28:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f28"}
execute if score error stats matches 1.. run return 1
# lui x1, 1092616192
data modify storage computer:cpu x1 set value 1092616192
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 84
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1084227584
data modify storage computer:cpu x2 set value 1084227584
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 92
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f19, f0, f1
data modify storage computer:cpu pc set value 96
data modify storage computer:cpu f19 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f19:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f19"}
execute if score error stats matches 1.. run return 1
# lui x1, 1065353216
data modify storage computer:cpu x1 set value 1065353216
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 104
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1077936128
data modify storage computer:cpu x2 set value 1077936128
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 112
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fdiv.s f18, f0, f1
data modify storage computer:cpu pc set value 116
data modify storage computer:cpu f18 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f18:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f0",b:"f1",c:"f1",rd:"f18"}
execute if score error stats matches 1.. run return 1
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 124
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
data modify storage computer:cpu pc set value 128
return 1
