# 4 instructions, from pc 13516 to 13528
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# mul x23, x27, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/mul
data modify storage computer:cpu x23 set from storage computer:alu result
# sw x24, 0(x2)
data modify storage computer:cpu pc set value 13520
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:13524,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:13524,rest:2}
# sw x0, 8(x2)
data modify storage computer:cpu pc set value 13524
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:8}
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:13528,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:13528,rest:1}
# sw x23, 4(x2)
data modify storage computer:cpu pc set value 13528
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:4}
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 13532
return 1
