# 5 instructions, from pc 2980 to 2996
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x20, x18, 0
data modify storage computer:cpu x20 set from storage computer:cpu x18
# lw x9, 72(x2)
data modify storage computer:cpu pc set value 2984
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},72]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:72}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# fsgnj.s f8, f27, f27
data modify storage computer:cpu rs1_val set from storage computer:cpu f27
data modify storage computer:cpu rs2_val set from storage computer:cpu f27
function computer:instruction/fsgnj.s
data modify storage computer:cpu f8 set from storage computer:alu result
# addi x18, x19, 0
data modify storage computer:cpu x18 set from storage computer:cpu x19
# bge x0, x27, 1104
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 3000
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4100
return 1
