# 4 instructions, from pc 10876 to 10888
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fmul.s f15, f15, f13
data modify storage computer:alu result set compute default float {"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmul.s",a:"f15",b:"f13",c:"f13",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# addi x13, x13, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:1}
data modify storage computer:cpu x13 set from storage computer:alu result
# fle.s x15, f14, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fle.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, -12
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 10892
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10876
return 1
