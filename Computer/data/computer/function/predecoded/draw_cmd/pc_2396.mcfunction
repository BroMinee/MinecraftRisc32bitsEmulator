# blt x21, x26, -532
execute store result score _rs1 alu run data get storage computer:cpu x21
execute store result score _rs2 alu run data get storage computer:cpu x26
data modify storage computer:cpu pc set value 2400
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1864
return 1
