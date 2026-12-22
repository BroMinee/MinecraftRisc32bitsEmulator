data modify storage computer:ram_0 value set value 5243027
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 10528019
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 10485907
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 5285267
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value -5242733
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 5285395
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 5243027
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value -5200237
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value -10485613
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value -5200109
data remove storage computer:ram_36 float_value
data modify storage computer:ram_40 value set value -5242733
data remove storage computer:ram_40 float_value
data modify storage computer:ram_44 value set value -10442861
data remove storage computer:ram_44 float_value
data modify storage computer:ram_48 value set value 7340179
data remove storage computer:ram_48 float_value
data modify storage computer:ram_52 value set value 7383059
data remove storage computer:ram_52 float_value
data modify storage computer:ram_56 value set value 147
data remove storage computer:ram_56 float_value
data modify storage computer:ram_60 value set value 43155
data remove storage computer:ram_60 float_value
data modify storage computer:ram_64 value set value -1048429
data remove storage computer:ram_64 float_value
data modify storage computer:ram_68 value set value 43283
data remove storage computer:ram_68 float_value
data modify storage computer:ram_72 value set value 147
data remove storage computer:ram_72 float_value
data modify storage computer:ram_76 value set value -1005165
data remove storage computer:ram_76 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/slti"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 80
scoreboard players set predecoded alu 1
