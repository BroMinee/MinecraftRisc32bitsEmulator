# 11 instructions, from pc 0 to 40
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# lui x2, 2123788288
data modify storage computer:cpu x2 set value 2123788288
# addi x2, x2, 1689
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},1689]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:1689}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fadd.s f2, f0, f1
data modify storage computer:cpu pc set value 12
data modify storage computer:cpu f2 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f2:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f0",b:"f1",c:"f1",rd:"f2"}
execute if score error stats matches 1.. run return 1
# fadd.s f3, f1, f0
data modify storage computer:cpu pc set value 16
data modify storage computer:cpu f3 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}]}
execute if data storage computer:cpu {f3:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f1",b:"f0",c:"f0",rd:"f3"}
execute if score error stats matches 1.. run return 1
# lui x3, 1065353216
data modify storage computer:cpu x3 set value 1065353216
# fmv.w.x f4, x3
data modify storage computer:cpu pc set value 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x3
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# fadd.s f4, f0, f4
data modify storage computer:cpu pc set value 28
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f0",b:"f4",c:"f4",rd:"f4"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# fadd.s f5, f4, f0
data modify storage computer:cpu pc set value 32
data modify storage computer:cpu f5 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}]}
execute if data storage computer:cpu {f5:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f4",b:"f0",c:"f0",rd:"f5"}
execute if score error stats matches 1.. run return 1
# fadd.s f6, f1, f4
data modify storage computer:cpu pc set value 36
data modify storage computer:cpu f6 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"}]}
execute if data storage computer:cpu {f6:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f1",b:"f4",c:"f4",rd:"f6"}
execute if score error stats matches 1.. run return 1
# fadd.s f7, f4, f1
data modify storage computer:cpu pc set value 40
data modify storage computer:cpu f7 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f4"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f7:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f4",b:"f1",c:"f1",rd:"f7"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 44
return 1
