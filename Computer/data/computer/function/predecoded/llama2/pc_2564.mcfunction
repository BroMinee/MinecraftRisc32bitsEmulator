# bne x11, x15, -20
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 2568
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2544
return 1
