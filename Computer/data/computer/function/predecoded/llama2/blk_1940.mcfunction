# 4 instructions, from pc 1940 to 1952
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lw x14, 244(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},244]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:244}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x26, x26, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x26",imm:4}
data modify storage computer:cpu x26 set from storage computer:alu result
# add x24, x24, x25
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x24",b:"x25"}
data modify storage computer:cpu x24 set from storage computer:alu result
# jal x0, -80
data modify storage computer:cpu pc set value 1872
return 1
