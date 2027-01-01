# 5 instructions, from pc 11892 to 11908
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x12, x2, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:4}
data modify storage computer:cpu x12 set from storage computer:alu result
# lui x8, -858992640
data modify storage computer:cpu x8 set value -858992640
# addi x13, x12, 0
data modify storage computer:cpu x13 set from storage computer:cpu x12
# addi x8, x8, -819
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},-819]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x8",imm:-819}
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x9, x0, 9
data modify storage computer:cpu x9 set value 9
data modify storage computer:cpu pc set value 11912
return 1
