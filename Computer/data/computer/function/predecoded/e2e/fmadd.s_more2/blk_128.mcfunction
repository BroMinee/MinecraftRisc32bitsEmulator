# 32 instructions, from pc 128 to 252
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# fmadd f28, f0, f1, f2
data modify storage computer:cpu f28 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f28:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f0",b:"f1",c:"f2",rd:"f28"}
execute if score error stats matches 1.. run return 1
# lui x1, 1199570944
data modify storage computer:cpu x1 set value 1199570944
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 136
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1199570944
data modify storage computer:cpu x2 set value 1199570944
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 144
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 152
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmadd f26, f0, f1, f2
data modify storage computer:cpu pc set value 156
data modify storage computer:cpu f26 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f26:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f0",b:"f1",c:"f2",rd:"f26"}
execute if score error stats matches 1.. run return 1
# lui x1, 1073741824
data modify storage computer:cpu x1 set value 1073741824
# addi x1, x1, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 168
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
data modify storage computer:cpu pc set value 180
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 188
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmadd f24, f0, f1, f2
data modify storage computer:cpu pc set value 192
data modify storage computer:cpu f24 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f24:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f0",b:"f1",c:"f2",rd:"f24"}
execute if score error stats matches 1.. run return 1
# lui x1, 1078530048
data modify storage computer:cpu x1 set value 1078530048
# addi x1, x1, -37
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-37]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-37}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 204
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1076756480
data modify storage computer:cpu x2 set value 1076756480
# addi x2, x2, -1964
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1964]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1964}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 216
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, 1068826624
data modify storage computer:cpu x1 set value 1068826624
# addi x1, x1, 1267
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},1267]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:1267}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 228
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmadd f22, f0, f1, f2
data modify storage computer:cpu pc set value 232
data modify storage computer:cpu f22 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f22:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f0",b:"f1",c:"f2",rd:"f22"}
execute if score error stats matches 1.. run return 1
# lui x1, -8388608
data modify storage computer:cpu x1 set value -8388608
# addi x1, x1, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 244
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1065353216
data modify storage computer:cpu x2 set value 1065353216
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 252
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
data modify storage computer:cpu pc set value 256
return 1
