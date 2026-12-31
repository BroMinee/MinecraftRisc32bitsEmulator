# 7 instructions, from pc 10408 to 10432
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lui x14, 1077248
data modify storage computer:cpu x14 set value 1077248
# addi x15, x10, 3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},3]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:3}
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x10, -608(x14)
data modify storage computer:cpu pc set value 10416
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-608]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:-608}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# andi x15, x15, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -4
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# add x15, x10, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x10",b:"x15"}
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x15, -608(x14)
data modify storage computer:cpu pc set value 10428
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-608]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:-608}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:10432,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:10432,rest:1}
# jalr x0, 0(x1)
data modify storage computer:cpu pc set value 10432
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set from storage computer:alu result
execute if data storage computer:alu {result: 0} run scoreboard players set done stats 1
return 1
