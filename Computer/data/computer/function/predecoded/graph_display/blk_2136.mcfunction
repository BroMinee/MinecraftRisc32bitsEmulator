# 6 instructions, from pc 2136 to 2156
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# flw f29, 1508(x25)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},1508]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x25",imm:1508}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# lui x29, 8192
data modify storage computer:cpu x29 set value 8192
# flw f15, 1512(x29)
data modify storage computer:cpu pc set value 2144
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},1512]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x29",imm:1512}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmadd f14, f14, f29, f30
data modify storage computer:cpu pc set value 2148
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
data modify storage computer:cpu rs3_val set from storage computer:cpu f30
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fdiv.s f14, f14, f15
data modify storage computer:cpu pc set value 2152
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# jal x0, 556
data modify storage computer:cpu pc set value 2712
return 1
