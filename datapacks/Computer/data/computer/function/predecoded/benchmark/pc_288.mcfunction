# blt x10, x7, 36
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x7
data modify storage computer:cpu pc set value 292
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 324
return 1
