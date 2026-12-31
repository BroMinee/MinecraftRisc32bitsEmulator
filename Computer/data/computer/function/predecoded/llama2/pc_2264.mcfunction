# bne x23, x14, -76
execute store result score _rs1 alu run data get storage computer:cpu x23
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 2268
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2188
return 1
