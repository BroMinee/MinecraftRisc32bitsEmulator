data modify storage computer:ram_0 value set value 1077936311
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -268402605
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 1065353527
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -268369709
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 537931731
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 1077936311
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value -268402605
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value -1082130121
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value -268369709
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value 537931603
data remove storage computer:ram_36 float_value
data modify storage computer:ram_40 value set value -1069547337
data remove storage computer:ram_40 float_value
data modify storage computer:ram_44 value set value -268402605
data remove storage computer:ram_44 float_value
data modify storage computer:ram_48 value set value 1065353527
data remove storage computer:ram_48 float_value
data modify storage computer:ram_52 value set value -268369709
data remove storage computer:ram_52 float_value
data modify storage computer:ram_56 value set value 537931475
data remove storage computer:ram_56 float_value
data modify storage computer:ram_60 value set value -1069547337
data remove storage computer:ram_60 float_value
data modify storage computer:ram_64 value set value -268402605
data remove storage computer:ram_64 float_value
data modify storage computer:ram_68 value set value -1082130121
data remove storage computer:ram_68 float_value
data modify storage computer:ram_72 value set value -268369709
data remove storage computer:ram_72 float_value
data modify storage computer:ram_76 value set value 537931347
data remove storage computer:ram_76 float_value
data modify storage computer:ram_80 value set value -1037565769
data remove storage computer:ram_80 float_value
data modify storage computer:ram_84 value set value -268402605
data remove storage computer:ram_84 float_value
data modify storage computer:ram_88 value set value 536882643
data remove storage computer:ram_88 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fsgnjx.s"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 92
scoreboard players set predecoded alu 1
