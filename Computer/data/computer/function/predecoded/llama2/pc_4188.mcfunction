# bge x0, x11, 48
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 4192
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4236
return 1
