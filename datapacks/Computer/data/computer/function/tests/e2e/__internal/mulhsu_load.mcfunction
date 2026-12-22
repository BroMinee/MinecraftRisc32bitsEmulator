data modify storage computer:ram_0 value set value 3145875
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 5243155
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 35692979
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -1048045
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 2097811
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 38937395
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value -1047661
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value 1049619
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value 42181811
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value 1299
data remove storage computer:ram_36 float_value
data modify storage computer:ram_40 value set value 13751
data remove storage computer:ram_40 float_value
data modify storage computer:ram_44 value set value 60130707
data remove storage computer:ram_44 float_value
data modify storage computer:ram_48 value set value 45426227
data remove storage computer:ram_48 float_value
data modify storage computer:ram_52 value set value -2147481929
data remove storage computer:ram_52 float_value
data modify storage computer:ram_56 value set value -620909
data remove storage computer:ram_56 float_value
data modify storage computer:ram_60 value set value 2098963
data remove storage computer:ram_60 float_value
data modify storage computer:ram_64 value set value 48670643
data remove storage computer:ram_64 float_value
data modify storage computer:ram_68 value set value -2095085
data remove storage computer:ram_68 float_value
data modify storage computer:ram_72 value set value -1046381
data remove storage computer:ram_72 float_value
data modify storage computer:ram_76 value set value 51915059
data remove storage computer:ram_76 float_value
data modify storage computer:ram_80 value set value 1051027
data remove storage computer:ram_80 float_value
data modify storage computer:ram_84 value set value -1045997
data remove storage computer:ram_84 float_value
data modify storage computer:ram_88 value set value 55159475
data remove storage computer:ram_88 float_value
data modify storage computer:ram_92 value set value -1045741
data remove storage computer:ram_92 float_value
data modify storage computer:ram_96 value set value -1045613
data remove storage computer:ram_96 float_value
data modify storage computer:ram_100 value set value 58403891
data remove storage computer:ram_100 float_value
data modify storage computer:ram_104 value set value -2147480393
data remove storage computer:ram_104 float_value
data modify storage computer:ram_108 value set value 2100499
data remove storage computer:ram_108 float_value
data modify storage computer:ram_112 value set value 61648307
data remove storage computer:ram_112 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/mulhsu"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 116
scoreboard players set predecoded alu 1
