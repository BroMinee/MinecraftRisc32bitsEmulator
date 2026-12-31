# 2 instructions, from pc 4036 to 4040
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# sub x24, x9, x26
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x9",b:"x26"}
data modify storage computer:cpu x24 set from storage computer:alu result
# addi x16, x0, -1
data modify storage computer:cpu x16 set value -1
data modify storage computer:cpu pc set value 4044
return 1
