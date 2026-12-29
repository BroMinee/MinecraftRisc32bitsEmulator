# bne x13, x11, 36
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 1684
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1716
return 1
