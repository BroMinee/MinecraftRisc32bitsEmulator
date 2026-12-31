# 7 instructions, from pc 10800 to 10824
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lbu x14, 1(x26)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x26",imm:1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lbu x15, 1(x25)
data modify storage computer:cpu pc set value 10804
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x25",imm:1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x31, x0, 2
data modify storage computer:cpu x31 set value 2
# sb x14, 1(x25)
data modify storage computer:cpu pc set value 10812
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x25",imm:1}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:10816,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:10816,rest:3}
# sb x15, 1(x26)
data modify storage computer:cpu pc set value 10816
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x26",imm:1}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:10820,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:10820,rest:2}
# addi x15, x0, 3
data modify storage computer:cpu x15 set value 3
# bne x12, x15, 24
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 10828
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 10848
return 1
