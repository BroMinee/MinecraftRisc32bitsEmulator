# blt x15, x11, -28
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 4236
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4204
return 1
