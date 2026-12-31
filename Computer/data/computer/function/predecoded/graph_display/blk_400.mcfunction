# 2 instructions, from pc 400 to 404
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# sb x31, -948(x26)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},-948]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x26",imm:-948}
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:404,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:404,rest:1}
# beq x16, x0, 12
execute store result score _rs1 alu run data get storage computer:cpu x16
data modify storage computer:cpu pc set value 408
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 416
return 1
