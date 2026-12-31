# bne x25, x15, -24
execute store result score _rs1 alu run data get storage computer:cpu x25
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3104
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3076
return 1
