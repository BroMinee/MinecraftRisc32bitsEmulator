# 3 instructions, from pc 1204 to 1212
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x10, x0, 60
data modify storage computer:cpu x10 set value 60
# sh x10, -1086(x19)
data modify storage computer:cpu pc set value 1208
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},-1086]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x19",imm:-1086}
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1212,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1212,rest:1}
# jal x0, -216
data modify storage computer:cpu pc set value 996
return 1
