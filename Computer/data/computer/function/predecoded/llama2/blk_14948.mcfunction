# 3 instructions, from pc 14948 to 14956
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# sw x14, 0(x15)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:14952,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:14952,rest:2}
# addi x15, x15, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:4}
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x16, x15, -8
execute store result score _rs1 alu run data get storage computer:cpu x16
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 14960
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 14948
return 1
