# blt x20, x22, -1060
execute store result score _rs1 alu run data get storage computer:cpu x20
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 3196
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2132
return 1
