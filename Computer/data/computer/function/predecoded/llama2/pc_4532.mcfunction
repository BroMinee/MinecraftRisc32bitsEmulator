# bne x9, x22, -60
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 4536
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4472
return 1
