# blt x8, x21, -68
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x21
data modify storage computer:cpu pc set value 1244
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1172
return 1
