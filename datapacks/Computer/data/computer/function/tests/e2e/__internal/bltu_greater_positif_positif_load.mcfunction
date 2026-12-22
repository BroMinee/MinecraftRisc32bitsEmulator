data modify storage computer:ram_0 value set value 2146435219
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 2145386771
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value -31396637
data remove storage computer:ram_8 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/bltu_greater_positif_positif"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 12
scoreboard players set predecoded alu 1
