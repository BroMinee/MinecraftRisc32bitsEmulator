# bne x12, x24, -56
execute store result score _rs1 alu run data get storage computer:cpu x12
execute store result score _rs2 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 3656
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3596
return 1
