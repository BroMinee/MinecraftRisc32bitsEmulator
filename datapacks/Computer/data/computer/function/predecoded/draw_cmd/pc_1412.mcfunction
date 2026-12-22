# blt x11, x27, 876
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 1416
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2288
return 1
