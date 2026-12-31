# 5 instructions, from pc 9288 to 9304
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lw x14, 0(x2)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lw x30, 0(x14)
data modify storage computer:cpu pc set value 9292
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x14, x14, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:4}
data modify storage computer:cpu x14 set from storage computer:alu result
# sw x14, 0(x2)
data modify storage computer:cpu pc set value 9300
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:9304,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:9304,rest:1}
# bge x30, x0, 32
execute store result score _rs1 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 9308
execute unless score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 9336
return 1
