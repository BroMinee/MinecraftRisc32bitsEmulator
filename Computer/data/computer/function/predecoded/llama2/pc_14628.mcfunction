# bne x15, x29, -52
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 14632
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 14576
return 1
