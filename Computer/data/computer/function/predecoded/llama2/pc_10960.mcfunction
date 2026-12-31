# bne x15, x10, -84
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 10964
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 10876
return 1
