# 3 instructions, from pc 3676 to 3684
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# sw x0, 4(x30)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x30",imm:4}
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3680,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3680,rest:2}
# addi x30, x30, 8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},8]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x30",imm:8}
data modify storage computer:cpu x30 set from storage computer:alu result
# blt x28, x25, -24
execute store result score _rs1 alu run data get storage computer:cpu x28
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 3688
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3660
return 1
