# 6 instructions, from pc 0 to 20
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# auipc x2, 32768
data modify storage computer:cpu x2 set value 32768
# auipc x3, 16384
data modify storage computer:cpu x3 set value 16388
# auipc x4, 0
data modify storage computer:cpu x4 set value 8
# auipc x5, 4096
data modify storage computer:cpu x5 set value 4108
# auipc x6, -2147483648
data modify storage computer:cpu x6 set value -2147483632
# auipc x7, -4096
data modify storage computer:cpu x7 set value -4076
data modify storage computer:cpu pc set value 24
return 1
