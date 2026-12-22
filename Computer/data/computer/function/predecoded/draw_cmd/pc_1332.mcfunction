# blt x25, x24, 8
execute store result score _rs1 alu run data get storage computer:cpu x25
execute store result score _rs2 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 1336
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1340
return 1
