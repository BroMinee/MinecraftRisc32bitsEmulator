# bge x17, x12, 8
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 1344
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1348
return 1
