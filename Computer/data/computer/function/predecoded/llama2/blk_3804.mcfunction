# 6 instructions, from pc 3804 to 3824
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# addi x23, x19, 0
data modify storage computer:cpu x23 set from storage computer:cpu x19
# lw x25, 96(x2)
data modify storage computer:cpu pc set value 3808
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},96]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:96}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x25 set from storage computer:alu result
# lw x19, 64(x2)
data modify storage computer:cpu pc set value 3812
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},64]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:64}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
# addi x24, x26, 0
data modify storage computer:cpu x24 set from storage computer:cpu x26
# addi x9, x8, 0
data modify storage computer:cpu x9 set from storage computer:cpu x8
# jal x0, -1460
data modify storage computer:cpu pc set value 2364
return 1
