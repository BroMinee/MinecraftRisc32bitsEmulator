# bge x12, x15, 8
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1200
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1204
return 1
