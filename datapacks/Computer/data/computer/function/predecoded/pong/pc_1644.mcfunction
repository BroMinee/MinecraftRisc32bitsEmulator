# blt x0, x14, -152
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1648
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1492
return 1
