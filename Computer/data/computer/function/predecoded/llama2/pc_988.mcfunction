# blt x0, x23, 8
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 992
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 996
return 1
