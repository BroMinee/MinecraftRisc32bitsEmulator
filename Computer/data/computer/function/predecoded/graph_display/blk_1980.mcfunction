# 6 instructions, from pc 1980 to 2000
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# flw f29, 1428(x30)
data modify storage computer:alu a set from storage computer:cpu x30
data modify storage computer:alu b set value 1428
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# fmv.w.x f30, x0
data modify storage computer:cpu pc set value 1984
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# addi x29, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
# fsub.s f29, f15, f29
data modify storage computer:cpu pc set value 1992
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fsub.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# addi x31, x0, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 31
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# fsgnjn.s f31, f29, f29
data modify storage computer:cpu pc set value 2000
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/fsgnjn.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
data modify storage computer:cpu pc set value 2004
return 1
