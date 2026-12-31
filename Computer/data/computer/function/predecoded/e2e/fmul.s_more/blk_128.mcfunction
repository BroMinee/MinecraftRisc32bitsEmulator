# 32 instructions, from pc 128 to 252
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# fmv.w.x f0, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 786161664
data modify storage computer:cpu x2 set value 786161664
# addi x2, x2, 1791
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},1791]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:1791}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 140
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fmul.s f26, f0, f1
data modify storage computer:cpu pc set value 144
data modify storage computer:cpu f26 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f26:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f0",b:"f1",c:"f1",rd:"f26"}
execute if score error stats matches 1.. run return 1
# lui x1, 1069547520
data modify storage computer:cpu x1 set value 1069547520
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 152
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# fmul.s f0, f0, f0
data modify storage computer:cpu pc set value 156
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f0",b:"f0",c:"f0",rd:"f0"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x1, 1065353216
data modify storage computer:cpu x1 set value 1065353216
# addi x1, x1, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:1}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 168
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# lui x2, 1069547520
data modify storage computer:cpu x2 set value 1069547520
# fmv.w.x f3, x2
data modify storage computer:cpu pc set value 176
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# fmul.s f20, f2, f3
data modify storage computer:cpu pc set value 180
data modify storage computer:cpu f20 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}]}
execute if data storage computer:cpu {f20:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f2",b:"f3",c:"f3",rd:"f20"}
execute if score error stats matches 1.. run return 1
# lui x1, 1065353216
data modify storage computer:cpu x1 set value 1065353216
# addi x1, x1, 2
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},2]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:2}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 192
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# lui x2, 1069547520
data modify storage computer:cpu x2 set value 1069547520
# fmv.w.x f3, x2
data modify storage computer:cpu pc set value 200
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# fmul.s f19, f2, f3
data modify storage computer:cpu pc set value 204
data modify storage computer:cpu f19 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}]}
execute if data storage computer:cpu {f19:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f2",b:"f3",c:"f3",rd:"f19"}
execute if score error stats matches 1.. run return 1
# lui x1, 1065353216
data modify storage computer:cpu x1 set value 1065353216
# addi x1, x1, 3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},3]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:3}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 216
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# lui x2, 1069547520
data modify storage computer:cpu x2 set value 1069547520
# fmv.w.x f3, x2
data modify storage computer:cpu pc set value 224
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# fmul.s f18, f2, f3
data modify storage computer:cpu pc set value 228
data modify storage computer:cpu f18 set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f3"}]}
execute if data storage computer:cpu {f18:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f2",b:"f3",c:"f3",rd:"f18"}
execute if score error stats matches 1.. run return 1
# lui x1, 1073741824
data modify storage computer:cpu x1 set value 1073741824
# addi x1, x1, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 240
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# lui x2, 1065353216
data modify storage computer:cpu x2 set value 1065353216
# addi x2, x2, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:1}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f3, x2
data modify storage computer:cpu pc set value 252
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
data modify storage computer:cpu pc set value 256
return 1
