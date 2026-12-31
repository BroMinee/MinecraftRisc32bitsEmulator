# 5 instructions, from pc 1492 to 1508
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# fsw f15, 0(x29)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1496,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1496,rest:4}
# addi x30, x30, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x30",imm:1}
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x29, x29, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x29",imm:4}
data modify storage computer:cpu x29 set from storage computer:alu result
# add x31, x31, x19
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x31",b:"x19"}
data modify storage computer:cpu x31 set from storage computer:alu result
# blt x30, x25, -52
execute store result score _rs1 alu run data get storage computer:cpu x30
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 1512
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1456
return 1
