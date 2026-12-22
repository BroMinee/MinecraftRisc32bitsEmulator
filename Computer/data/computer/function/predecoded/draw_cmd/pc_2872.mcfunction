# blt x8, x20, 216
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x20
data modify storage computer:cpu pc set value 2876
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3088
return 1
