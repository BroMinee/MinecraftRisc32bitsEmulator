# bge x7, x12, 8
execute store result score _rs1 alu run data get storage computer:cpu x7
execute store result score _rs2 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 1356
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1360
return 1
