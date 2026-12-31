# 5 instructions, from pc 1536 to 1552
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x14, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x13, 8192
data modify storage computer:cpu x13 set value 8192
# sb x14, -1089(x13)
data modify storage computer:cpu pc set value 1544
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value -1089
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1548,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1548,rest:2}
# lb x14, -1090(x25)
data modify storage computer:cpu pc set value 1548
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value -1090
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x14, x0, 12
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1556
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1564
return 1
