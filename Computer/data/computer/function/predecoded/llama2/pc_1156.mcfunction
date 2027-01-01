# bge x0, x21, 3924
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x21
data modify storage computer:cpu pc set value 1160
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 5080
return 1
