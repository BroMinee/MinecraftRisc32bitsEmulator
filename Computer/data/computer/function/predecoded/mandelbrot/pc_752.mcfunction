# bne x20, x15, -604
execute store result score _rs1 alu run data get storage computer:cpu x20
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 756
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 148
return 1
