# 6 instructions, from pc 2656 to 2676
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# sw x9, 148(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},148]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:148}
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2660,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2660,rest:5}
# sw x18, 144(x2)
data modify storage computer:cpu pc set value 2660
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},144]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:144}
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2664,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2664,rest:4}
# sw x19, 140(x2)
data modify storage computer:cpu pc set value 2664
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},140]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:140}
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2668,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2668,rest:3}
# sw x20, 136(x2)
data modify storage computer:cpu pc set value 2668
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},136]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:136}
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2672,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2672,rest:2}
# sw x21, 132(x2)
data modify storage computer:cpu pc set value 2672
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},132]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:132}
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2676,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2676,rest:1}
# bge x0, x22, 708
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 2680
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3384
return 1
