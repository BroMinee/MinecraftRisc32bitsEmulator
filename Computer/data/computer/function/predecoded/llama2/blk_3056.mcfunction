# 4 instructions, from pc 3056 to 3068
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f15, 1736(x15)
data modify storage computer:cpu pc set value 3060
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1736]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1736}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# addi x15, x8, 0
data modify storage computer:cpu x15 set from storage computer:cpu x8
# fdiv.s f14, f15, f10
data modify storage computer:cpu pc set value 3068
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f15"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f10"}}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f15",b:"f10",c:"f10",rd:"f14"}
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 3072
return 1
