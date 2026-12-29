# bne x24, x22, -52
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 2188
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2132
return 1
