# bne x11, x29, -20
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1616
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1592
return 1
