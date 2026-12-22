# blt x20, x26, 220
execute store result score _rs1 alu run data get storage computer:cpu x20
execute store result score _rs2 alu run data get storage computer:cpu x26
data modify storage computer:cpu pc set value 3584
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3800
return 1
