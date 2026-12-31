# 32 instructions, from pc 0 to 124
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1065353216
data modify storage computer:cpu x2 set value 1065353216
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 12
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, 1065353216
data modify storage computer:cpu x1 set value 1065353216
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmadd f31, f0, f1, f2
data modify storage computer:cpu pc set value 24
data modify storage computer:cpu f31 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f31:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f0",b:"f1",c:"f2",rd:"f31"}
execute if score error stats matches 1.. run return 1
# lui x1, 1065353216
data modify storage computer:cpu x1 set value 1065353216
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# addi x2, x0, 0
data modify storage computer:cpu x2 set value 0
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 40
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, 1073741824
data modify storage computer:cpu x1 set value 1073741824
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 48
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmadd f30, f0, f1, f2
data modify storage computer:cpu pc set value 52
data modify storage computer:cpu f30 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f30:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f0",b:"f1",c:"f2",rd:"f30"}
execute if score error stats matches 1.. run return 1
# lui x1, -1082130432
data modify storage computer:cpu x1 set value -1082130432
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 60
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, -1082130432
data modify storage computer:cpu x2 set value -1082130432
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 68
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 76
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmadd f29, f0, f1, f2
data modify storage computer:cpu pc set value 80
data modify storage computer:cpu f29 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f29:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f0",b:"f1",c:"f2",rd:"f29"}
execute if score error stats matches 1.. run return 1
# lui x1, 1069547520
data modify storage computer:cpu x1 set value 1069547520
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 88
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1069547520
data modify storage computer:cpu x2 set value 1069547520
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 96
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, 1048576000
data modify storage computer:cpu x1 set value 1048576000
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 104
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmadd f27, f0, f1, f2
data modify storage computer:cpu pc set value 108
data modify storage computer:cpu f27 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f27:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f0",b:"f1",c:"f2",rd:"f27"}
execute if score error stats matches 1.. run return 1
# lui x1, 1120403456
data modify storage computer:cpu x1 set value 1120403456
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 116
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1008979968
data modify storage computer:cpu x2 set value 1008979968
# addi x2, x2, 1802
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},1802]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:1802}
data modify storage computer:cpu x2 set from storage computer:alu result
data modify storage computer:cpu pc set value 128
return 1
