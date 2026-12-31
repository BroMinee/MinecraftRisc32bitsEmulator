# 32 instructions, from pc 0 to 124
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# lui x1, 8388608
data modify storage computer:cpu x1 set value 8388608
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 8388608
data modify storage computer:cpu x2 set value 8388608
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 12
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fnmsub f31, f0, f1, f2
data modify storage computer:cpu pc set value 24
data modify storage computer:cpu f31 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f31:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f0",b:"f1",c:"f2",rd:"f31"}
execute if score error stats matches 1.. run return 1
# lui x1, 2139095040
data modify storage computer:cpu x1 set value 2139095040
# addi x1, x1, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 36
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1065353216
data modify storage computer:cpu x2 set value 1065353216
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, 2139095040
data modify storage computer:cpu x1 set value 2139095040
# addi x1, x1, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 56
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fnmsub f30, f0, f1, f2
data modify storage computer:cpu pc set value 60
data modify storage computer:cpu f30 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f30:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f0",b:"f1",c:"f2",rd:"f30"}
execute if score error stats matches 1.. run return 1
# lui x1, 1621983232
data modify storage computer:cpu x1 set value 1621983232
# addi x1, x1, -1812
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1812]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1812}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 72
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 507305984
data modify storage computer:cpu x2 set value 507305984
# addi x2, x2, 1288
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},1288]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:1288}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 84
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 92
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fnmsub f29, f0, f1, f2
data modify storage computer:cpu pc set value 96
data modify storage computer:cpu f29 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:negate","input":{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}},{"type":"minecraft:storage","storage":"computer:cpu","path":"f2"}]}
execute if data storage computer:cpu {f29:0.0f} run function computer:instruction/fast/float_slow {op:"fnmsub",a:"f0",b:"f1",c:"f2",rd:"f29"}
execute if score error stats matches 1.. run return 1
# lui x1, 1078530048
data modify storage computer:cpu x1 set value 1078530048
# addi x1, x1, -37
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-37]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-37}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 108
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
data modify storage computer:cpu pc set value 120
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, 1092616192
data modify storage computer:cpu x1 set value 1092616192
data modify storage computer:cpu pc set value 128
return 1
