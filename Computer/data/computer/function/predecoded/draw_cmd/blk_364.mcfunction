# 5 instructions, from pc 364 to 380
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lw x13, 16(x8)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},16]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:16}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# lw x12, 48(x8)
data modify storage computer:cpu pc set value 368
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},48]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:48}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# lw x11, 0(x8)
data modify storage computer:cpu pc set value 372
data modify storage computer:cpu _mem_addr set from storage computer:cpu x8
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lw x10, 32(x8)
data modify storage computer:cpu pc set value 376
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},32]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:32}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 3544
data modify storage computer:cpu x1 set value 384
data modify storage computer:cpu pc set value 3924
return 1
