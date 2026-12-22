data modify storage computer:ram_0 value set value 1147142419
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 1074876851
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 33554579
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 1074876851
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 32506003
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value -2147483081
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 1074942643
data remove storage computer:ram_24 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/sra_0"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 28
scoreboard players set predecoded alu 1
