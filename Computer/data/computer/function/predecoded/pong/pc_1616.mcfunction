# blt x11, x14, -976
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1620
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 640
return 1
