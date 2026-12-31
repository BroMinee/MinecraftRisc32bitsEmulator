# 4 instructions, from pc 10828 to 10840
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lbu x14, 2(x26)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},2]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x26",imm:2}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lbu x15, 2(x25)
data modify storage computer:cpu pc set value 10832
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},2]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x25",imm:2}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x14, 2(x25)
data modify storage computer:cpu pc set value 10836
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},2]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x25",imm:2}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:10840,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:10840,rest:1}
# sb x15, 2(x26)
data modify storage computer:cpu pc set value 10840
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},2]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x26",imm:2}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 10844
return 1
