# 3 instructions, from pc 340 to 348
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x26, x26, 512
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},512]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x26",imm:512}
data modify storage computer:cpu x26 set from storage computer:alu result
# addi x27, x0, 0
data modify storage computer:cpu x27 set value 0
# lui x25, 4096
data modify storage computer:cpu x25 set value 4096
data modify storage computer:cpu pc set value 352
return 1
