# blt x23, x30, 836
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 1496
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2328
return 1
