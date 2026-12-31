# 8 instructions, from pc 10996 to 11024
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# sub x8, x19, x18
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x19",b:"x18"}
data modify storage computer:cpu x8 set from storage computer:alu result
# srli x8, x8, 1
data modify storage computer:cpu x8 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":2},"right":1073741824},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":1073741824},"right":2},-1073741824]}]}
# add x8, x8, x18
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x8",b:"x18"}
data modify storage computer:cpu x8 set from storage computer:alu result
# mul x9, x8, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/mul
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x10, x23, 0
data modify storage computer:cpu x10 set from storage computer:cpu x23
# add x9, x22, x9
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x22",b:"x9"}
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x11, x9, 0
data modify storage computer:cpu x11 set from storage computer:cpu x9
# jalr x1, 0(x20)
data modify storage computer:cpu pc set value 11024
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x1 set value 11028
data modify storage computer:cpu pc set from storage computer:alu result
return 1
