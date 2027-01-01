# bne x25, x9, -28
execute store result score _rs1 alu run data get storage computer:cpu x25
execute store result score _rs2 alu run data get storage computer:cpu x9
data modify storage computer:cpu pc set value 3196
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3164
return 1
