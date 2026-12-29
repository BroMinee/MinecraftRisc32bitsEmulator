# blt x9, x27, -164
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 1720
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1552
return 1
