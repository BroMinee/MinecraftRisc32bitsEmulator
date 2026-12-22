data modify storage computer:ram_0 value set value 5243027
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 10486035
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 2142643
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 10486291
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 5243539
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 5387059
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 44041107
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value 44041235
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value 8631475
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value 1299
data remove storage computer:ram_36 float_value
data modify storage computer:ram_40 value set value 1050003
data remove storage computer:ram_40 float_value
data modify storage computer:ram_44 value set value 11875891
data remove storage computer:ram_44 float_value
data modify storage computer:ram_48 value set value -1046893
data remove storage computer:ram_48 float_value
data modify storage computer:ram_52 value set value 1050387
data remove storage computer:ram_52 float_value
data modify storage computer:ram_56 value set value 15120307
data remove storage computer:ram_56 float_value
data modify storage computer:ram_60 value set value 1050643
data remove storage computer:ram_60 float_value
data modify storage computer:ram_64 value set value -1046381
data remove storage computer:ram_64 float_value
data modify storage computer:ram_68 value set value 18364723
data remove storage computer:ram_68 float_value
data modify storage computer:ram_72 value set value 2451
data remove storage computer:ram_72 float_value
data modify storage computer:ram_76 value set value 2579
data remove storage computer:ram_76 float_value
data modify storage computer:ram_80 value set value 21609139
data remove storage computer:ram_80 float_value
data modify storage computer:ram_84 value set value -2147480777
data remove storage computer:ram_84 float_value
data modify storage computer:ram_88 value set value -324845
data remove storage computer:ram_88 float_value
data modify storage computer:ram_92 value set value -2147480649
data remove storage computer:ram_92 float_value
data modify storage computer:ram_96 value set value 24853555
data remove storage computer:ram_96 float_value
data modify storage computer:ram_100 value set value 23837875
data remove storage computer:ram_100 float_value
data modify storage computer:ram_104 value set value 3347
data remove storage computer:ram_104 float_value
data modify storage computer:ram_108 value set value -1045101
data remove storage computer:ram_108 float_value
data modify storage computer:ram_112 value set value 29179443
data remove storage computer:ram_112 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/sltu"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 116
scoreboard players set predecoded alu 1
