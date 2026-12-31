# 2 instructions, from pc 3940 to 3944
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fdiv.s f15, f20, f21
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f20"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f21"}}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fdiv.s",a:"f20",b:"f21",c:"f21",rd:"f15"}
execute if score error stats matches 1.. run return 1
# addi x15, x10, 0
data modify storage computer:cpu x15 set from storage computer:cpu x10
data modify storage computer:cpu pc set value 3948
return 1
