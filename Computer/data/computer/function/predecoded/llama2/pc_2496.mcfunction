# bge x0, x22, 256
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 2500
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2752
return 1
