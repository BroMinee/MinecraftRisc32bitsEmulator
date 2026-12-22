# blt x23, x10, 824
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 1500
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2320
return 1
