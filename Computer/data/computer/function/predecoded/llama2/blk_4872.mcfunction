# 5 instructions, from pc 4872 to 4888
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x10, x10, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:1}
data modify storage computer:cpu x10 set from storage computer:alu result
# sw x10, -156(x18)
data modify storage computer:cpu pc set value 4876
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},-156]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x18",imm:-156}
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4880,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4880,rest:3}
# addi x15, x0, 1
data modify storage computer:cpu x15 set value 1
# addi x11, x0, 0
data modify storage computer:cpu x11 set value 0
# bge x0, x25, -216
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 4892
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4672
return 1
