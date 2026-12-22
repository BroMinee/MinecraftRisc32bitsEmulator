# bge x6, x15, 316
execute store result score _rs1 alu run data get storage computer:cpu x6
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3596
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3908
return 1
