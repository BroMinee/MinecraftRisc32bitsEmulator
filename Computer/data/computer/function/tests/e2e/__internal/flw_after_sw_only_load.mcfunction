data modify storage computer:ram_0 value set value 1069547703
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 268435731
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 1122339
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 73735
data remove storage computer:ram_12 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/flw_after_sw_only"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 16
scoreboard players set predecoded alu 1
