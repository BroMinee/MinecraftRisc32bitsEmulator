# bge x13, x12, 988
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 608
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1592
return 1
