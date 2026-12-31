# 7 instructions, from pc 508 to 532
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lui x25, 268304384
data modify storage computer:cpu x25 set value 268304384
# lui x15, 16384
data modify storage computer:cpu x15 set value 16384
# addi x14, x25, 768
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu imm set value 768
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# lbu x15, -1050(x15)
data modify storage computer:cpu pc set value 520
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value -1050
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x14, 8(x2)
data modify storage computer:cpu pc set value 524
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:528,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:528,rest:2}
# lw x14, 768(x25)
data modify storage computer:cpu pc set value 528
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value 768
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x15, x0, 888
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 536
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1420
return 1
