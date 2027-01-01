# 4 instructions, from pc 7856 to 7868
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x21, x24, 0
data modify storage computer:cpu x21 set from storage computer:cpu x24
# add x26, x27, x18
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x27",b:"x18"}
data modify storage computer:cpu x26 set from storage computer:alu result
# addi x24, x24, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x24",imm:1}
data modify storage computer:cpu x24 set from storage computer:alu result
# addi x8, x0, 0
data modify storage computer:cpu x8 set value 0
data modify storage computer:cpu pc set value 7872
return 1
