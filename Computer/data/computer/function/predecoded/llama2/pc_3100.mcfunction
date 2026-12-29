# bne x18, x19, -28
execute store result score _rs1 alu run data get storage computer:cpu x18
execute store result score _rs2 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 3104
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3072
return 1
