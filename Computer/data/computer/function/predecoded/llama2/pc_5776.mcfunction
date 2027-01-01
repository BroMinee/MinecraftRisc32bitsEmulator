# bge x13, x15, 72
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 5780
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 5848
return 1
