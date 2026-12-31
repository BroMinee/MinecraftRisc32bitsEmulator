# 3 instructions, from pc 1964 to 1972
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x15, 16384
data modify storage computer:cpu x15 set value 16384
# sb x24, -1050(x15)
data modify storage computer:cpu pc set value 1968
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value -1050
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1972,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1972,rest:1}
# jal x0, -552
data modify storage computer:cpu pc set value 1420
return 1
