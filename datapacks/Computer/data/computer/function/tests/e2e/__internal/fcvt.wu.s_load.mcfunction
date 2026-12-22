data modify storage computer:ram_0 value set value 1109917879
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -268402605
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value -1072660525
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -1037565769
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value -268402605
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value -1072660653
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 147
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value -268402605
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value -1072660781
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value 1065353399
data remove storage computer:ram_36 float_value
data modify storage computer:ram_40 value set value -268402605
data remove storage computer:ram_40 float_value
data modify storage computer:ram_44 value set value -1072660909
data remove storage computer:ram_44 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fcvt.wu.s"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 48
scoreboard players set predecoded alu 1
