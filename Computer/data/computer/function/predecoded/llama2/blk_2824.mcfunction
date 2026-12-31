# 4 instructions, from pc 2824 to 2836
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fsw f15, 0(x17)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2828,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2828,rest:3}
# addi x17, x17, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x17",imm:4}
data modify storage computer:cpu x17 set from storage computer:alu result
# add x29, x29, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x29",b:"x13"}
data modify storage computer:cpu x29 set from storage computer:alu result
# bne x17, x30, -48
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 2840
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2788
return 1
