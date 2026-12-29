# blt x0, x8, 36
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 224
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 256
return 1
