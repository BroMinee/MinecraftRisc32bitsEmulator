# 4 instructions, from pc 3072 to 3084
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x15, 4096
data modify storage computer:cpu x15 set value 4096
# addi x6, x0, 15
data modify storage computer:cpu x6 set value 15
# addi x31, x15, 1772
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1772]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1772}
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x17, x0, 255
data modify storage computer:cpu x17 set value 255
data modify storage computer:cpu pc set value 3088
return 1
