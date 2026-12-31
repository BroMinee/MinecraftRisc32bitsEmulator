# 5 instructions, from pc 10116 to 10132
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x2, x2, -80
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-80]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-80}
data modify storage computer:cpu x2 set from storage computer:alu result
# sw x24, 40(x2)
data modify storage computer:cpu pc set value 10120
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},40]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:40}
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:10124,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:10124,rest:3}
# sw x1, 76(x2)
data modify storage computer:cpu pc set value 10124
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},76]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:76}
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:10128,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:10128,rest:2}
# srli x24, x11, 1
data modify storage computer:cpu x24 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":2},"right":1073741824},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":1073741824},"right":2},-1073741824]}]}
# beq x24, x0, 728
execute store result score _rs1 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 10136
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10860
return 1
