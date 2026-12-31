# 10 instructions, from pc 524 to 560
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# addi x11, x13, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# slli x11, x11, 16
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":32768},"right":2},-2147483648]}]}
# srli x11, x11, 16
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":65536},"right":65536}
# add x11, x11, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# slli x11, x11, 2
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},"right":2},-2147483648]}]}
# add x11, x16, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# sw x10, 0(x11)
data modify storage computer:cpu pc set value 548
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:552,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:552,rest:3}
# andi x11, x14, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 4
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x20, x21, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
# beq x11, x0, 72
execute store result score _rs1 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 564
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 632
return 1
