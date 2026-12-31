# 2 instructions, from pc 2596 to 2600
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lw x28, 192(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},192]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:192}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x28 set from storage computer:alu result
# add x28, x28, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x28",b:"x14"}
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 2604
return 1
