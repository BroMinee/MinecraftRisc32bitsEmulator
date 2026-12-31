# bne x15, x6, -144
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 5412
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5264
return 1
