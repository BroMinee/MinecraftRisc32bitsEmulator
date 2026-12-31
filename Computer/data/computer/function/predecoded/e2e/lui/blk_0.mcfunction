# 7 instructions, from pc 0 to 24
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lui x1, 647168
data modify storage computer:cpu x1 set value 647168
# addi x2, x0, 1
data modify storage computer:cpu x2 set value 1
# lui x2, 16773120
data modify storage computer:cpu x2 set value 16773120
# lui x3, -4096
data modify storage computer:cpu x3 set value -4096
# addi x3, x3, 2047
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},2047]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x3",imm:2047}
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x3, x3, 2047
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},2047]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x3",imm:2047}
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x3, x3, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x3",imm:1}
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 28
return 1
