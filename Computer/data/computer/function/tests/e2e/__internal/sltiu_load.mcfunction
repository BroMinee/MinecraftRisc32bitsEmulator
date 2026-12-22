data modify storage computer:ram_0 value set value 5243027
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value 10531219
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 10486291
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value 5386899
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 44040979
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 44250003
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value 1043
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value 1324179
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value 1299
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value 341395
data remove storage computer:ram_36 float_value
data modify storage computer:ram_40 value set value 104859155
data remove storage computer:ram_40 float_value
data modify storage computer:ram_44 value set value -641389
data remove storage computer:ram_44 float_value
data modify storage computer:ram_48 value set value 2145388307
data remove storage computer:ram_48 float_value
data modify storage computer:ram_52 value set value 2146908051
data remove storage computer:ram_52 float_value
data modify storage computer:ram_56 value set value 2146437139
data remove storage computer:ram_56 float_value
data modify storage computer:ram_60 value set value 2146973843
data remove storage computer:ram_60 float_value
data modify storage computer:ram_64 value set value 5245203
data remove storage computer:ram_64 float_value
data modify storage computer:ram_68 value set value 1653139
data remove storage computer:ram_68 float_value
data modify storage computer:ram_72 value set value 2579
data remove storage computer:ram_72 float_value
data modify storage computer:ram_76 value set value 1718931
data remove storage computer:ram_76 float_value
data modify storage computer:ram_80 value set value 1048578835
data remove storage computer:ram_80 float_value
data modify storage computer:ram_84 value set value -4506733
data remove storage computer:ram_84 float_value
data modify storage computer:ram_88 value set value -1045485
data remove storage computer:ram_88 float_value
data modify storage computer:ram_92 value set value -246637
data remove storage computer:ram_92 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/sltiu"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 96
scoreboard players set predecoded alu 1
