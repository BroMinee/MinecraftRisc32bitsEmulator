# 5 instructions, from pc 452 to 468
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# sw x10, 240(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 240
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:456,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:456,rest:4}
# lui x10, 8192
data modify storage computer:cpu x10 set value 8192
# addi x10, x10, 1636
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1636
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# lw x20, 152(x2)
data modify storage computer:cpu pc set value 464
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 152
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x20 set from storage computer:alu result
# jal x1, 5704
data modify storage computer:cpu x1 set value 472
data modify storage computer:cpu pc set value 6172
return 1
