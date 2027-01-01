# bne x22, x18, -328
execute store result score _rs1 alu run data get storage computer:cpu x22
execute store result score _rs2 alu run data get storage computer:cpu x18
data modify storage computer:cpu pc set value 2340
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2008
return 1
