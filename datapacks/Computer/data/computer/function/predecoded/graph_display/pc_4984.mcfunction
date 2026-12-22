# bne x5, x14, 696
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4988
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5680
return 1
