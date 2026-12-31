# 8 instructions, from pc 1724 to 1752
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# mul x15, x15, x25
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/mul
data modify storage computer:cpu x15 set from storage computer:alu result
# add x13, x13, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x11"}
data modify storage computer:cpu x13 set from storage computer:alu result
# mul x7, x8, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/mul
data modify storage computer:cpu x7 set from storage computer:alu result
# sw x15, 64(x2)
data modify storage computer:cpu pc set value 1736
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},64]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:64}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1740,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1740,rest:4}
# addi x15, x23, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x23",imm:1}
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x23, x17, 0
data modify storage computer:cpu x23 set from storage computer:cpu x17
# addi x17, x15, 0
data modify storage computer:cpu x17 set from storage computer:cpu x15
# sub x5, x13, x7
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x7"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x13",b:"x7"}
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 1756
return 1
