# 3 instructions, from pc 2044 to 2052
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fsw f10, -4(x26)
data modify storage computer:alu a set from storage computer:cpu x26
data modify storage computer:alu b set value -4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2048,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2048,rest:2}
# fadd.s f23, f23, f10
data modify storage computer:cpu pc set value 2048
data modify storage computer:cpu rs1_val set from storage computer:cpu f23
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
# bne x24, x23, -28
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 2056
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2024
return 1
