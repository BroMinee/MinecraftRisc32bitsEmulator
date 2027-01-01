# 4 instructions, from pc 4100 to 4112
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x10, 16384
data modify storage computer:cpu x10 set value 16384
# addi x10, x10, -932
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},-932]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:-932}
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x11, x27, 0
data modify storage computer:cpu x11 set from storage computer:cpu x27
# jal x1, 7420
data modify storage computer:cpu x1 set value 4116
data modify storage computer:cpu pc set value 11532
return 1
