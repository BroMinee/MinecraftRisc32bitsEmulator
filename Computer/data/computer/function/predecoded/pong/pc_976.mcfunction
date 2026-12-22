# blt x14, x12, 700
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 980
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1676
return 1
