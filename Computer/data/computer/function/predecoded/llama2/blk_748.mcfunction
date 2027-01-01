# 5 instructions, from pc 748 to 764
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x11, 16384
data modify storage computer:cpu x11 set value 16384
# addi x11, x11, 1568
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},1568]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:1568}
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x12, x0, 4
data modify storage computer:cpu x12 set value 4
# addi x10, x2, 332
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},332]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:332}
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 13696
data modify storage computer:cpu x1 set value 768
data modify storage computer:cpu pc set value 14460
return 1
