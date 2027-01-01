# 11 instructions, from pc 7600 to 7640
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# add x20, x20, x21
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x20",b:"x21"}
data modify storage computer:cpu x20 set from storage computer:alu result
# slli x20, x20, 1
data modify storage computer:cpu x20 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},"right":1073741824},"right":2},-2147483648]}]}
# add x15, x20, x22
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x20",b:"x22"}
data modify storage computer:cpu x15 set from storage computer:alu result
# slli x15, x15, 2
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":536870912},"right":2},-2147483648]}]}
# add x20, x25, x20
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x25",b:"x20"}
data modify storage computer:cpu x20 set from storage computer:alu result
# add x20, x20, x22
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x20",b:"x22"}
data modify storage computer:cpu x20 set from storage computer:alu result
# add x25, x25, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x25",b:"x15"}
data modify storage computer:cpu x25 set from storage computer:alu result
# sw x24, 92(x25)
data modify storage computer:cpu pc set value 7628
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},92]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x25",imm:92}
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7632,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7632,rest:3}
# sb x23, 0(x20)
data modify storage computer:cpu pc set value 7632
data modify storage computer:cpu _mem_addr set from storage computer:cpu x20
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7636,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7636,rest:2}
# addi x15, x0, 32
data modify storage computer:cpu x15 set value 32
# bltu x15, x23, 40
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/bltu
data modify storage computer:cpu pc set value 7644
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 7680
return 1
