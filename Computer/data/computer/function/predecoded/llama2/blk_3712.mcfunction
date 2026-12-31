# 3 instructions, from pc 3712 to 3720
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# sw x0, 4(x29)
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3716,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3716,rest:2}
# addi x29, x29, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value 8
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
# bge x11, x25, -2208
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 3724
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1512
return 1
