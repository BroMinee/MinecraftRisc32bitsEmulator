# bge x0, x8, 40
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 2932
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2968
return 1
