# 12 instructions, from pc 5140 to 5184
execute unless score _n_cycles Time matches 12.. run return fail
scoreboard players remove _n_cycles Time 12
scoreboard players add cycle stats 12
scoreboard players add pc_predecoded_hit alu 12
# addi x11, x11, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# andi x11, x11, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
# add x11, x12, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# lbu x16, 320(x11)
data modify storage computer:cpu pc set value 5152
data modify storage computer:alu a set from storage computer:cpu x11
data modify storage computer:alu b set value 320
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# add x11, x12, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# slli x13, x13, 2
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":536870912},"right":2},-2147483648]}]}
# add x13, x12, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/add
data modify storage computer:cpu x13 set from storage computer:alu result
# sb x16, 0(x11)
data modify storage computer:cpu pc set value 5168
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5172,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5172,rest:4}
# addi x10, x10, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# sw x0, 64(x13)
data modify storage computer:cpu pc set value 5176
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value 64
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5180,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5180,rest:2}
# addi x16, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# jal x0, -152
data modify storage computer:cpu pc set value 5032
return 1
