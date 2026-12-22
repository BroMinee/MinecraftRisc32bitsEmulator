data modify storage computer:ram_0 value set value 2146435219
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -805306057
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 2145452307
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -31393053
data remove storage computer:ram_12 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/bgeu_greater_positif_negatif"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 16
scoreboard players set predecoded alu 1
