data modify storage computer:ram_0 value set value 647351
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 1048851
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 16773431
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -3657
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 2146533779
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 2146533779
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 1147283
data remove storage computer:ram_24 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/lui"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 28
scoreboard players set predecoded alu 1
