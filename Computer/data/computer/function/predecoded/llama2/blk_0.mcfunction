# 10 instructions, from pc 0 to 36
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# addi x2, x2, -896
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -896
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# lui x11, 16384
data modify storage computer:cpu x11 set value 16384
# addi x11, x11, 1008
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 1008
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x12, x0, 28
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 28
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x10, x2, 128
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 128
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# sw x1, 892(x2)
data modify storage computer:cpu pc set value 20
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 892
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:24,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:24,rest:4}
# sw x8, 888(x2)
data modify storage computer:cpu pc set value 24
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 888
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:28,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:28,rest:3}
# sw x18, 880(x2)
data modify storage computer:cpu pc set value 28
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 880
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:32,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:32,rest:2}
# sw x20, 872(x2)
data modify storage computer:cpu pc set value 32
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 872
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:36,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:36,rest:1}
# jal x1, 9064
data modify storage computer:cpu x1 set value 40
data modify storage computer:cpu pc set value 9100
return 1
