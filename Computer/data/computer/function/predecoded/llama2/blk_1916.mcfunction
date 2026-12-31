# 3 instructions, from pc 1916 to 1924
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fsgnj.s f10, f9, f9
data modify storage computer:cpu rs1_val set from storage computer:cpu f9
data modify storage computer:cpu rs2_val set from storage computer:cpu f9
function computer:instruction/fsgnj.s
data modify storage computer:cpu f10 set from storage computer:alu result
# addi x19, x19, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x19",imm:1}
data modify storage computer:cpu x19 set from storage computer:alu result
# jal x1, 2400
data modify storage computer:cpu x1 set value 1928
data modify storage computer:cpu pc set value 4324
return 1
