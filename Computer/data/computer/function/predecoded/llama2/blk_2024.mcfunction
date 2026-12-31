# 5 instructions, from pc 2024 to 2040
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# flw f10, 0(x26)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x26
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# addi x24, x24, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x24",imm:1}
data modify storage computer:cpu x24 set from storage computer:alu result
# addi x26, x26, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x26",imm:4}
data modify storage computer:cpu x26 set from storage computer:alu result
# fsub.s f10, f10, f8
data modify storage computer:cpu pc set value 2036
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fsub.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# jal x1, 2376
data modify storage computer:cpu x1 set value 2044
data modify storage computer:cpu pc set value 4416
return 1
