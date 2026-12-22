# bge x15, x28, 40
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 1056
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1092
return 1
