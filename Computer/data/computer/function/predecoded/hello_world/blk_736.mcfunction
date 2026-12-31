# 10 instructions, from pc 736 to 772
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# slli x11, x11, 6
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":33554432},64]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":33554432},"right":2},-2147483648]}]}
# add x11, x11, x10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x11",b:"x10"}
data modify storage computer:cpu x11 set from storage computer:alu result
# slli x12, x12, 16
data modify storage computer:cpu x12 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":32768},"right":2},-2147483648]}]}
# slli x13, x13, 8
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":8388608},256]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":8388608},"right":2},-2147483648]}]}
# slli x11, x11, 2
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":536870912},"right":2},-2147483648]}]}
# add x12, x12, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x13"}
data modify storage computer:cpu x12 set from storage computer:alu result
# lui x15, 268369920
data modify storage computer:cpu x15 set value 268369920
# add x12, x12, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x14"}
data modify storage computer:cpu x12 set from storage computer:alu result
# add x15, x15, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x11"}
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x12, 0(x15)
data modify storage computer:cpu pc set value 772
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 776
return 1
