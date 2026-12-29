# bne x29, x17, -20
execute store result score _rs1 alu run data get storage computer:cpu x29
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 3512
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3488
return 1
