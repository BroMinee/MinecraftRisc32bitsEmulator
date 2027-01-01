# 8 instructions, from pc 4184 to 4212
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# addi x15, x9, 0
data modify storage computer:cpu x15 set from storage computer:cpu x9
# lui x19, 1081344
data modify storage computer:cpu x19 set value 1081344
# addi x9, x23, 0
data modify storage computer:cpu x9 set from storage computer:cpu x23
# addi x19, x19, -612
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},-612]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x19",imm:-612}
data modify storage computer:cpu x19 set from storage computer:alu result
# lui x18, 1081344
data modify storage computer:cpu x18 set value 1081344
# lui x21, 1081344
data modify storage computer:cpu x21 set value 1081344
# sw x25, 8(x2)
data modify storage computer:cpu pc set value 4208
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:8}
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4212,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4212,rest:1}
# addi x23, x15, 0
data modify storage computer:cpu x23 set from storage computer:cpu x15
data modify storage computer:cpu pc set value 4216
return 1
