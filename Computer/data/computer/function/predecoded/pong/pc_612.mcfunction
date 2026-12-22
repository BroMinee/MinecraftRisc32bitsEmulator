# blt x13, x8, 964
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 616
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1576
return 1
