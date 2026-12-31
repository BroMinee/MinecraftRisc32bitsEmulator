# 6 instructions, from pc 384 to 404
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# fmv.w.x f0, x1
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
data modify storage computer:cpu pc set value 396
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsub.s f4, f0, f1
data modify storage computer:cpu pc set value 400
data modify storage computer:cpu f4 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f4:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f0",b:"f1",c:"f1",rd:"f4"}
execute if score error stats matches 1.. run return 1
# fsub.s f3, f1, f0
data modify storage computer:cpu pc set value 404
data modify storage computer:cpu f3 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f3:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f1",b:"f0",c:"f0",rd:"f3"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 408
return 1
