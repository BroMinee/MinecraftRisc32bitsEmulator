# 32 instructions, from pc 128 to 252
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# fmv.w.x f2, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fnmsub f28, f0, f1, f2
data modify storage computer:cpu pc set value 132
data modify storage computer:cpu f28 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f28:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f0",b:"f1",c:"f2",rd:"f28"}
execute if score error stats matches 1.. run return 1
# lui x1, 1199570944
data modify storage computer:cpu x1 set value 1199570944
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 140
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1199570944
data modify storage computer:cpu x2 set value 1199570944
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 148
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 156
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fnmsub f27, f0, f1, f2
data modify storage computer:cpu pc set value 160
data modify storage computer:cpu f27 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f27:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f0",b:"f1",c:"f2",rd:"f27"}
execute if score error stats matches 1.. run return 1
# lui x1, 1073741824
data modify storage computer:cpu x1 set value 1073741824
# addi x1, x1, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 172
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1073741824
data modify storage computer:cpu x2 set value 1073741824
# addi x2, x2, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 184
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, 1082130432
data modify storage computer:cpu x1 set value 1082130432
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 192
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fnmsub f24, f0, f1, f2
data modify storage computer:cpu pc set value 196
data modify storage computer:cpu f24 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f24:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f0",b:"f1",c:"f2",rd:"f24"}
execute if score error stats matches 1.. run return 1
# lui x1, 1423286272
data modify storage computer:cpu x1 set value 1423286272
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 204
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 860094464
data modify storage computer:cpu x2 set value 860094464
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 212
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, 1218621440
data modify storage computer:cpu x1 set value 1218621440
# addi x1, x1, -2048
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-2048]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-2048}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 224
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fnmsub f23, f0, f1, f2
data modify storage computer:cpu pc set value 228
data modify storage computer:cpu f23 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f23:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f0",b:"f1",c:"f2",rd:"f23"}
execute if score error stats matches 1.. run return 1
# lui x1, 1123479552
data modify storage computer:cpu x1 set value 1123479552
# addi x1, x1, -1671
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1671]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1671}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 240
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1145389056
data modify storage computer:cpu x2 set value 1145389056
# addi x2, x2, 397
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},397]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:397}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 252
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
data modify storage computer:cpu pc set value 256
return 1
