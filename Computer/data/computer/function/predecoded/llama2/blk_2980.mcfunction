# 5 instructions, from pc 2980 to 2996
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x20, x18, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
# lw x9, 72(x2)
data modify storage computer:cpu pc set value 2984
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 72
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# fsgnj.s f8, f27, f27
data modify storage computer:cpu pc set value 2988
data modify storage computer:cpu rs1_val set from storage computer:cpu f27
data modify storage computer:cpu rs2_val set from storage computer:cpu f27
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# addi x18, x19, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x18 set from storage computer:alu result
# bge x0, x27, 1104
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 3000
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4100
return 1
