data modify storage computer:ram_0 value set value 32506003
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 4194707
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 275
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 2103337271
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 1636892947
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 2097187
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 2098211
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value 2097699
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value -31420765
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value -31421277
data remove storage computer:ram_36 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/sb"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 40
scoreboard players set predecoded alu 1
