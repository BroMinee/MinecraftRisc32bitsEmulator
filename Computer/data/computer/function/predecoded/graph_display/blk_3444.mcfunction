# 4 instructions, from pc 3444 to 3456
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x11, x2, 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 20
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# sb x0, 0(x10)
data modify storage computer:cpu pc set value 3448
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3452,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3452,rest:2}
# addi x10, x18, 1288
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu imm set value 1288
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 4232
data modify storage computer:cpu x1 set value 3460
data modify storage computer:cpu pc set value 7688
return 1
