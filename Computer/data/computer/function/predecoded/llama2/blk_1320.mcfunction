# 6 instructions, from pc 1320 to 1340
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# flw f13, 0(x16)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x16
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# flw f14, 0(x11)
data modify storage computer:cpu pc set value 1324
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# addi x11, x11, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:4}
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x16, x16, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x16",imm:4}
data modify storage computer:cpu x16 set from storage computer:alu result
# fmadd f15, f13, f14, f15
data modify storage computer:cpu pc set value 1336
data modify storage computer:alu result set compute default float {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"f13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"f14"}]},{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"}]}
execute if data storage computer:alu {result:0.0f} run function computer:instruction/fast/float_slow {op:"fmadd",a:"f13",b:"f14",c:"f15",rd:"f15"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# bne x10, x11, -20
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 1344
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1320
return 1
