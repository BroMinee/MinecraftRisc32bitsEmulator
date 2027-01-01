# 4 instructions, from pc 4892 to 4904
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x15, x0, 10
data modify storage computer:cpu x15 set value 10
# addi x24, x2, 128
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},128]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:128}
data modify storage computer:cpu x24 set from storage computer:alu result
# addi x20, x0, 0
data modify storage computer:cpu x20 set value 0
# sub x25, x15, x25
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x15",b:"x25"}
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 4908
return 1
