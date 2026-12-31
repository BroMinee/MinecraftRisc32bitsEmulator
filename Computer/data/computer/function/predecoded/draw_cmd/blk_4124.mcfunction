# 10 instructions, from pc 4124 to 4160
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# slli x11, x9, 16
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},"right":32768},"right":2},-2147483648]}]}
# slli x10, x8, 16
data modify storage computer:cpu x10 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":32768},"right":2},-2147483648]}]}
# addi x15, x0, 25
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 25
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x0, 40
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 40
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# srli x11, x11, 16
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":65536},"right":65536}
# srli x10, x10, 16
data modify storage computer:cpu x10 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":65536},"right":65536}
# addi x13, x0, 60
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 60
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x0, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 255
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# sw x16, 12(x2)
data modify storage computer:cpu pc set value 4156
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 12
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4160,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4160,rest:1}
# jal x1, 424
data modify storage computer:cpu x1 set value 4164
data modify storage computer:cpu pc set value 4584
return 1
