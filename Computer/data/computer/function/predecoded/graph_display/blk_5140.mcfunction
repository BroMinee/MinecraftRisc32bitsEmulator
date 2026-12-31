# 12 instructions, from pc 5140 to 5184
execute unless score _n_cycles Time matches 12.. run return fail
scoreboard players remove _n_cycles Time 12
scoreboard players add cycle stats 12
scoreboard players add pc_predecoded_hit alu 12
# addi x11, x11, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:-1}
data modify storage computer:cpu x11 set from storage computer:alu result
# andi x11, x11, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x11 set from storage computer:alu result
# add x11, x12, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x11"}
data modify storage computer:cpu x11 set from storage computer:alu result
# lbu x16, 320(x11)
data modify storage computer:cpu pc set value 5152
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},320]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:320}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# add x11, x12, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x13"}
data modify storage computer:cpu x11 set from storage computer:alu result
# slli x13, x13, 2
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":536870912},"right":2},-2147483648]}]}
# add x13, x12, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x13"}
data modify storage computer:cpu x13 set from storage computer:alu result
# sb x16, 0(x11)
data modify storage computer:cpu pc set value 5168
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5172,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5172,rest:4}
# addi x10, x10, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:-1}
data modify storage computer:cpu x10 set from storage computer:alu result
# sw x0, 64(x13)
data modify storage computer:cpu pc set value 5176
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},64]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x13",imm:64}
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5180,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5180,rest:2}
# addi x16, x0, 1
data modify storage computer:cpu x16 set value 1
# jal x0, -152
data modify storage computer:cpu pc set value 5032
return 1
