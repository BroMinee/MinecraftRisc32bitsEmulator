data modify storage computer:ram_0 value set value 44040339
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -805240877
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value -44040045
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -805241005
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 147
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value -805241133
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 1048723
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value -805241261
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value -1048429
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value -805241389
data remove storage computer:ram_36 float_value
data modify storage computer:ram_40 value set value -2147483465
data remove storage computer:ram_40 float_value
data modify storage computer:ram_44 value set value -999277
data remove storage computer:ram_44 float_value
data modify storage computer:ram_48 value set value -805241517
data remove storage computer:ram_48 float_value
data modify storage computer:ram_52 value set value -2147483465
data remove storage computer:ram_52 float_value
data modify storage computer:ram_56 value set value -805241645
data remove storage computer:ram_56 float_value
data modify storage computer:ram_60 value set value 268435603
data remove storage computer:ram_60 float_value
data modify storage computer:ram_64 value set value -805241773
data remove storage computer:ram_64 float_value
data modify storage computer:ram_68 value set value 16777399
data remove storage computer:ram_68 float_value
data modify storage computer:ram_72 value set value 1081491
data remove storage computer:ram_72 float_value
data modify storage computer:ram_76 value set value -805241901
data remove storage computer:ram_76 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fcvt.s.w"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 80
scoreboard players set predecoded alu 1
