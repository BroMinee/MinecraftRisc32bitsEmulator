# 7 instructions, from pc 8988 to 9012
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lw x8, 40(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 40
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
# lw x18, 32(x2)
data modify storage computer:cpu pc set value 8992
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 32
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x18 set from storage computer:alu result
# lw x19, 28(x2)
data modify storage computer:cpu pc set value 8996
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
# lw x20, 24(x2)
data modify storage computer:cpu pc set value 9000
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 24
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x20 set from storage computer:alu result
# lw x21, 20(x2)
data modify storage computer:cpu pc set value 9004
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
# lw x22, 16(x2)
data modify storage computer:cpu pc set value 9008
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 16
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x22 set from storage computer:alu result
# lw x23, 12(x2)
data modify storage computer:cpu pc set value 9012
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 12
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 9016
return 1
