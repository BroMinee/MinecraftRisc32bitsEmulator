# blt x30, x13, 900
execute store result score _rs1 alu run data get storage computer:cpu x30
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 1464
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2360
return 1
