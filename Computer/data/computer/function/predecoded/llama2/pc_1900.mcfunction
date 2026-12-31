# bne x24, x14, 1584
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1904
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3484
return 1
