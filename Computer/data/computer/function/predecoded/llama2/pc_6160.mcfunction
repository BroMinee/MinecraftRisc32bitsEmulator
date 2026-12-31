# blt x15, x13, -992
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 6164
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 5168
return 1
