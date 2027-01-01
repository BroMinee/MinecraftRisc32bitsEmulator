# bge x27, x13, 124
execute store result score _rs1 alu run data get storage computer:cpu x27
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 6960
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 7080
return 1
