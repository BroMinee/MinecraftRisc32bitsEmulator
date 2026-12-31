# bge x0, x14, 148
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 8032
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 8176
return 1
