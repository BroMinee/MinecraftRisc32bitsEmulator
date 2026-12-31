# 9 instructions, from pc 2252 to 2284
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# lw x8, 152(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 152
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
# lw x9, 148(x2)
data modify storage computer:cpu pc set value 2256
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 148
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# lw x18, 144(x2)
data modify storage computer:cpu pc set value 2260
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 144
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x18 set from storage computer:alu result
# lw x19, 140(x2)
data modify storage computer:cpu pc set value 2264
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 140
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
# lw x20, 136(x2)
data modify storage computer:cpu pc set value 2268
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 136
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x20 set from storage computer:alu result
# lw x21, 132(x2)
data modify storage computer:cpu pc set value 2272
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 132
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
# lw x22, 128(x2)
data modify storage computer:cpu pc set value 2276
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 128
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x22 set from storage computer:alu result
# lw x23, 124(x2)
data modify storage computer:cpu pc set value 2280
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 124
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x23 set from storage computer:alu result
# lw x26, 112(x2)
data modify storage computer:cpu pc set value 2284
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 112
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 2288
return 1
