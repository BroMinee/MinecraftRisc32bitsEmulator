data modify storage computer:ram_0 value set value 1078526135
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -694124397
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 268435731
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -268402605
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 74791
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 8462471
data remove storage computer:ram_20 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fsw_flw_offset"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 24
scoreboard players set predecoded alu 1
