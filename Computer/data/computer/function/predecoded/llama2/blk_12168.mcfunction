# 7 instructions, from pc 12168 to 12192
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lui x14, 268304384
data modify storage computer:cpu x14 set value 268304384
# addi x14, x14, 1284
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},1284]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:1284}
data modify storage computer:cpu x14 set from storage computer:alu result
# add x14, x15, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x14"}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 45
data modify storage computer:cpu x13 set value 45
# sub x30, x0, x30
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":0,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x0",b:"x30"}
data modify storage computer:cpu x30 set from storage computer:alu result
# sb x13, 0(x14)
data modify storage computer:cpu pc set value 12188
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:12192,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:12192,rest:1}
# addi x15, x15, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1}
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 12196
return 1
