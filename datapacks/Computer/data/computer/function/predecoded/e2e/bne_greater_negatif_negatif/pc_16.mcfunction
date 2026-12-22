# bne x1, x2, -16
execute store result score _rs1 alu run data get storage computer:cpu x1
execute store result score _rs2 alu run data get storage computer:cpu x2
data modify storage computer:cpu pc set value 20
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 0
return 1
