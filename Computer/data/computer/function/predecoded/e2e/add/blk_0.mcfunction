# 6 instructions, from pc 0 to 20
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x1, -4096
data modify storage computer:cpu x1 set value -4096
# addi x2, x0, 2047
data modify storage computer:cpu x2 set value 2047
# addi x2, x2, 2047
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},2047]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:2047}
data modify storage computer:cpu x2 set from storage computer:alu result
# add x3, x2, x1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x2",b:"x1"}
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x4, x0, 3
data modify storage computer:cpu x4 set value 3
# add x4, x3, x4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x4"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x3",b:"x4"}
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
