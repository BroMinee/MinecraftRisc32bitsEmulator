# blt x15, x8, -564
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 1288
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 720
return 1
