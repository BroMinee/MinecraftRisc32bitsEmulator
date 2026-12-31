# 7 instructions, from pc 148 to 172
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x15, x0, 41
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 41
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x15, 0(x10)
data modify storage computer:cpu pc set value 152
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:156,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:156,rest:5}
# addi x15, x0, 61
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 61
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x15, 1(x10)
data modify storage computer:cpu pc set value 160
data modify storage computer:alu a set from storage computer:cpu x10
data modify storage computer:alu b set value 1
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:164,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:164,rest:3}
# addi x11, x10, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# lw x10, 12(x2)
data modify storage computer:cpu pc set value 168
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 12
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 2984
data modify storage computer:cpu x1 set value 176
data modify storage computer:cpu pc set value 3156
return 1
