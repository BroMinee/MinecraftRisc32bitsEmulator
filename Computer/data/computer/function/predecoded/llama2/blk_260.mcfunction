# 5 instructions, from pc 260 to 276
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# mul x8, x10, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mul
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x11, x0, 4
data modify storage computer:cpu x11 set value 4
# sw x29, 188(x2)
data modify storage computer:cpu pc set value 268
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},188]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:188}
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:272,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:272,rest:2}
# div x8, x8, x6
data modify storage computer:cpu pc set value 272
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
# jal x1, 10168
data modify storage computer:cpu x1 set value 280
data modify storage computer:cpu pc set value 10444
return 1
