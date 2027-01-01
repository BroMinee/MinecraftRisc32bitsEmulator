# bge x0, x14, 148
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 11336
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 11480
return 1
