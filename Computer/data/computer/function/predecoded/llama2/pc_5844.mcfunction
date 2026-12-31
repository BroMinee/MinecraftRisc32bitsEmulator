# bge x31, x13, 228
execute store result score _rs1 alu run data get storage computer:cpu x31
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 5848
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 6072
return 1
