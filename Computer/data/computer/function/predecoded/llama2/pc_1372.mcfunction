# bge x0, x27, 2284
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 1376
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3656
return 1
