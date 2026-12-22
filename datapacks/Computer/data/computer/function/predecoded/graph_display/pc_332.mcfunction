# bne x5, x6, 3948
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x6
data modify storage computer:cpu pc set value 336
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4280
return 1
