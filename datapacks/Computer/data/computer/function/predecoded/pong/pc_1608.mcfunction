# blt x14, x11, -392
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 1612
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1216
return 1
