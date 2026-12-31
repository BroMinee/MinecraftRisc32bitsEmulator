# bge x15, x18, 1084
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x18
data modify storage computer:cpu pc set value 3220
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4300
return 1
