# 32 instructions, from pc 1072 to 1196
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# lui x10, 16384
data modify storage computer:cpu x10 set value 16384
# lhu x14, -1052(x10)
data modify storage computer:cpu pc set value 1076
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},-1052]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x10",imm:-1052}
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x15, -858992640
data modify storage computer:cpu x15 set value -858992640
# addi x15, x15, -819
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-819]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:-819}
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x14, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:1}
data modify storage computer:cpu x14 set from storage computer:alu result
# slli x14, x14, 16
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":32768},"right":2},-2147483648]}]}
# srli x14, x14, 16
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":65536},"right":65536}
# mulhu x12, x14, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mulhu
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x13, x13, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:1}
data modify storage computer:cpu x13 set from storage computer:alu result
# sh x13, -1046(x18)
data modify storage computer:cpu pc set value 1108
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},-1046]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x18",imm:-1046}
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1112,rest:22}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1112,rest:22}
# sh x14, -1052(x10)
data modify storage computer:cpu pc set value 1112
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},-1052]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x10",imm:-1052}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1116,rest:21}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1116,rest:21}
# lui x11, 268304384
data modify storage computer:cpu x11 set value 268304384
# srli x12, x12, 3
data modify storage computer:cpu x12 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":8},"right":536870912}
# slli x13, x12, 2
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":536870912},"right":2},-2147483648]}]}
# add x13, x13, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x12"}
data modify storage computer:cpu x13 set from storage computer:alu result
# slli x12, x12, 16
data modify storage computer:cpu x12 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":32768},"right":2},-2147483648]}]}
# srli x12, x12, 16
data modify storage computer:cpu x12 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":65536},"right":65536}
# slli x13, x13, 1
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":1073741824},"right":2},-2147483648]}]}
# sub x14, x14, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x14",b:"x13"}
data modify storage computer:cpu x14 set from storage computer:alu result
# mulhu x13, x12, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mulhu
data modify storage computer:cpu x13 set from storage computer:alu result
# slli x14, x14, 16
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":32768},"right":2},-2147483648]}]}
# srli x14, x14, 16
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":65536},"right":65536}
# sw x14, 28(x11)
data modify storage computer:cpu pc set value 1160
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:28}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1164,rest:9}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1164,rest:9}
# srli x13, x13, 3
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":8},"right":536870912}
# slli x14, x13, 2
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":536870912},"right":2},-2147483648]}]}
# add x14, x14, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x14",b:"x13"}
data modify storage computer:cpu x14 set from storage computer:alu result
# slli x13, x13, 16
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":32768},"right":2},-2147483648]}]}
# srli x13, x13, 16
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":65536},"right":65536}
# slli x14, x14, 1
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":1073741824},"right":2},-2147483648]}]}
# sub x12, x12, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x12",b:"x14"}
data modify storage computer:cpu x12 set from storage computer:alu result
# mulhu x14, x13, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mulhu
data modify storage computer:cpu x14 set from storage computer:alu result
# slli x12, x12, 16
data modify storage computer:cpu x12 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":32768},"right":2},-2147483648]}]}
data modify storage computer:cpu pc set value 1200
return 1
