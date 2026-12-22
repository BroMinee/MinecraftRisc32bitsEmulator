data modify storage computer:ram_0 value set value 1086324919
data remove storage computer:ram_0 float_value
data modify storage computer:ram_4 value set value -268402605
data remove storage computer:ram_4 float_value
data modify storage computer:ram_8 value set value 1077936439
data remove storage computer:ram_8 float_value
data modify storage computer:ram_12 value set value -268369709
data remove storage computer:ram_12 float_value
data modify storage computer:ram_16 value set value 403734483
data remove storage computer:ram_16 float_value
data modify storage computer:ram_20 value set value 1065353399
data remove storage computer:ram_20 float_value
data modify storage computer:ram_24 value set value -268402605
data remove storage computer:ram_24 float_value
data modify storage computer:ram_28 value set value 1065353527
data remove storage computer:ram_28 float_value
data modify storage computer:ram_32 value set value -268369709
data remove storage computer:ram_32 float_value
data modify storage computer:ram_36 value set value 403734355
data remove storage computer:ram_36 float_value
data modify storage computer:ram_40 value set value -1082130249
data remove storage computer:ram_40 float_value
data modify storage computer:ram_44 value set value -268402605
data remove storage computer:ram_44 float_value
data modify storage computer:ram_48 value set value 1073742135
data remove storage computer:ram_48 float_value
data modify storage computer:ram_52 value set value -268369709
data remove storage computer:ram_52 float_value
data modify storage computer:ram_56 value set value 403734227
data remove storage computer:ram_56 float_value
data modify storage computer:ram_60 value set value -1061158729
data remove storage computer:ram_60 float_value
data modify storage computer:ram_64 value set value -268402605
data remove storage computer:ram_64 float_value
data modify storage computer:ram_68 value set value -1069547209
data remove storage computer:ram_68 float_value
data modify storage computer:ram_72 value set value -268369709
data remove storage computer:ram_72 float_value
data modify storage computer:ram_76 value set value 403734099
data remove storage computer:ram_76 float_value
data modify storage computer:ram_80 value set value 1092616375
data remove storage computer:ram_80 float_value
data modify storage computer:ram_84 value set value -268402605
data remove storage computer:ram_84 float_value
data modify storage computer:ram_88 value set value 1084227895
data remove storage computer:ram_88 float_value
data modify storage computer:ram_92 value set value -268369709
data remove storage computer:ram_92 float_value
data modify storage computer:ram_96 value set value 403732947
data remove storage computer:ram_96 float_value
data modify storage computer:ram_100 value set value 1065353399
data remove storage computer:ram_100 float_value
data modify storage computer:ram_104 value set value -268402605
data remove storage computer:ram_104 float_value
data modify storage computer:ram_108 value set value 1077936439
data remove storage computer:ram_108 float_value
data modify storage computer:ram_112 value set value -268369709
data remove storage computer:ram_112 float_value
data modify storage computer:ram_116 value set value 403732819
data remove storage computer:ram_116 float_value
data modify storage computer:ram_120 value set value 147
data remove storage computer:ram_120 float_value
data modify storage computer:ram_124 value set value -268402605
data remove storage computer:ram_124 float_value
data modify storage computer:ram_128 value set value 1084227895
data remove storage computer:ram_128 float_value
data modify storage computer:ram_132 value set value -268369709
data remove storage computer:ram_132 float_value
data modify storage computer:ram_136 value set value 403732691
data remove storage computer:ram_136 float_value
data modify storage computer:ram_140 value set value 1065353399
data remove storage computer:ram_140 float_value
data modify storage computer:ram_144 value set value -268402605
data remove storage computer:ram_144 float_value
data modify storage computer:ram_148 value set value 1056964919
data remove storage computer:ram_148 float_value
data modify storage computer:ram_152 value set value -268369709
data remove storage computer:ram_152 float_value
data modify storage computer:ram_156 value set value 403732435
data remove storage computer:ram_156 float_value
function computer:reset
data modify storage computer:cpu predecoded_prog set value "e2e/fdiv.s"
scoreboard players set code_start alu 0
scoreboard players set code_end alu 160
scoreboard players set predecoded alu 1
