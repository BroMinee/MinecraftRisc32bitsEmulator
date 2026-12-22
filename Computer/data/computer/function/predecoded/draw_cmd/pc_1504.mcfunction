# blt x13, x23, 808
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 1508
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2312
return 1
