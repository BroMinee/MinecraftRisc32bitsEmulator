# bge x0, x25, -216
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 4892
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4672
return 1
