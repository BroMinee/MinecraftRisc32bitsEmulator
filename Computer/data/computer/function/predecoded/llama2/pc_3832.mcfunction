# blt x0, x13, -1928
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 3836
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1904
return 1
