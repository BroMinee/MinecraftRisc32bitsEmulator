# bge x15, x13, 1268
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 5324
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 6588
return 1
