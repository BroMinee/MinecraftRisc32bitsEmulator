# blt x28, x6, 852
execute store result score _rs1 alu run data get storage computer:cpu x28
execute store result score _rs2 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 1492
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2340
return 1
