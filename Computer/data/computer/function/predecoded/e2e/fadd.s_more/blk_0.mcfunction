# 7 instructions, from pc 0 to 24
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lui x1, 2139070464
data modify storage computer:cpu x1 set value 2139070464
# addi x1, x1, 2047
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},2047]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:2047}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, -13279232
data modify storage computer:cpu x2 set value -13279232
# addi x2, x2, -1464
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1464]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1464}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fadd.s f2, f0, f1
data modify storage computer:cpu pc set value 24
data modify storage computer:cpu f2 set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}]}
execute if data storage computer:cpu {f2:0.0f} run function computer:instruction/fast/float_slow {op:"fadd.s",a:"f0",b:"f1",c:"f1",rd:"f2"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 28
return 1
