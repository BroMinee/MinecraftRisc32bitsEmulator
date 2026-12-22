# bge x23, x30, -848
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 2348
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1496
return 1
