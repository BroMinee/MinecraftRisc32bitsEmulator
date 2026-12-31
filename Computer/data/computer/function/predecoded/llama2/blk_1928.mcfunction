# 3 instructions, from pc 1928 to 1936
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fdiv.s f8, f8, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f8
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# fsw f8, 0(x26)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x26
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1936,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1936,rest:1}
# beq x19, x23, 20
execute store result score _rs1 alu run data get storage computer:cpu x19
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 1940
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1956
return 1
