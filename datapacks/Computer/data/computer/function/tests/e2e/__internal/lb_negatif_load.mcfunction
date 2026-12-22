data modify storage computer:ram_0 value set value 268435603
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 131
data remove storage computer:ram_4 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/lb_negatif"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 8
scoreboard players set predecoded alu 1
