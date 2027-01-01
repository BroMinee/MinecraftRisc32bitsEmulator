# 15 instructions, from pc 4556 to 4612
execute unless score _n_cycles Time matches 15.. run return fail
scoreboard players remove _n_cycles Time 15
scoreboard players add cycle stats 15
scoreboard players add pc_predecoded_hit alu 15
# add x15, x26, x10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x26",b:"x10"}
data modify storage computer:cpu x15 set from storage computer:alu result
# slli x15, x15, 1
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":1073741824},"right":2},-2147483648]}]}
# add x17, x15, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x23"}
data modify storage computer:cpu x17 set from storage computer:alu result
# slli x17, x17, 2
data modify storage computer:cpu x17 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},"right":536870912},"right":2},-2147483648]}]}
# add x15, x19, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x19",b:"x15"}
data modify storage computer:cpu x15 set from storage computer:alu result
# add x15, x15, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x23"}
data modify storage computer:cpu x15 set from storage computer:alu result
# add x17, x19, x17
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x19",b:"x17"}
data modify storage computer:cpu x17 set from storage computer:alu result
# sb x0, 0(x15)
data modify storage computer:cpu pc set value 4584
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4588,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4588,rest:7}
# sw x0, 92(x17)
data modify storage computer:cpu pc set value 4588
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},92]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x17",imm:92}
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4592,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4592,rest:6}
# addi x23, x23, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x23",imm:1}
data modify storage computer:cpu x23 set from storage computer:alu result
# addi x15, x0, 10
data modify storage computer:cpu x15 set value 10
# addi x10, x6, 0
data modify storage computer:cpu x10 set from storage computer:cpu x6
# addi x27, x27, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x27",imm:4}
data modify storage computer:cpu x27 set from storage computer:alu result
# addi x24, x24, 6
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},6]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x24",imm:6}
data modify storage computer:cpu x24 set from storage computer:alu result
# bne x23, x15, -260
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4616
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4352
return 1
