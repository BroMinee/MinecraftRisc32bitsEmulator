# 13 instructions, from pc 448 to 496
execute unless score _n_cycles Time matches 13.. run return fail
scoreboard players remove _n_cycles Time 13
scoreboard players add cycle stats 13
scoreboard players add pc_predecoded_hit alu 13
# lui x13, 268304384
data modify storage computer:cpu x13 set value 268304384
# addi x13, x13, 256
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 256
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# sw x13, 8(x2)
data modify storage computer:cpu pc set value 456
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:460,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:460,rest:10}
# lui x15, -858992640
data modify storage computer:cpu x15 set value -858992640
# lui x13, 268304384
data modify storage computer:cpu x13 set value 268304384
# addi x13, x13, 512
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 512
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x15, x15, -819
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -819
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x26, 48(x2)
data modify storage computer:cpu pc set value 476
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 48
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:480,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:480,rest:5}
# sw x22, 64(x2)
data modify storage computer:cpu pc set value 480
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 64
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:484,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:484,rest:4}
# sw x27, 44(x2)
data modify storage computer:cpu pc set value 484
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 44
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:488,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:488,rest:3}
# sw x13, 4(x2)
data modify storage computer:cpu pc set value 488
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:492,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:492,rest:2}
# sw x15, 12(x2)
data modify storage computer:cpu pc set value 492
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 12
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:496,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:496,rest:1}
# addi x26, x0, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 3
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 500
return 1
