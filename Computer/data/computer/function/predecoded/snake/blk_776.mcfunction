# 11 instructions, from pc 776 to 816
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# lhu x13, -1048(x8)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},-1048]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:-1048}
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 130
data modify storage computer:cpu x14 set value 130
# slli x13, x13, 1
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":1073741824},"right":2},-2147483648]}]}
# add x13, x9, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x9",b:"x13"}
data modify storage computer:cpu x13 set from storage computer:alu result
# lhu x10, 0(x13)
data modify storage computer:cpu pc set value 796
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x12, x0, 255
data modify storage computer:cpu x12 set value 255
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# srli x11, x10, 6
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":64},"right":67108864}
# andi x10, x10, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 63
function computer:instruction/andi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 1172
data modify storage computer:cpu x1 set value 820
data modify storage computer:cpu pc set value 1988
return 1
