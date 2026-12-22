# blt x18, x30, 296
execute store result score _rs1 alu run data get storage computer:cpu x18
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 104
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 396
return 1
