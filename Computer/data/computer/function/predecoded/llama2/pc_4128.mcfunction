# blt x0, x11, -1016
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 4132
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3112
return 1
