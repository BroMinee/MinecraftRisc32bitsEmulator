# 3 instructions, from pc 4180 to 4188
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lw x11, 264(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 264
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# sw x10, 260(x2)
data modify storage computer:cpu pc set value 4184
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 260
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4188,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4188,rest:1}
# bge x0, x11, 48
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 4192
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4236
return 1
