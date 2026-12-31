# 7 instructions, from pc 384 to 408
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lw x15, 152(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 152
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x10, 244(x2)
data modify storage computer:cpu pc set value 388
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 244
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:392,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:392,rest:5}
# lw x10, 136(x2)
data modify storage computer:cpu pc set value 392
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 136
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x11, x0, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# mul x10, x10, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x10 set from storage computer:alu result
# mul x10, x10, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/mul
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 7536
data modify storage computer:cpu x1 set value 412
data modify storage computer:cpu pc set value 7944
return 1
