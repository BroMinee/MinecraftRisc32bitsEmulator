# bne x9, x28, -48
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 1360
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1308
return 1
