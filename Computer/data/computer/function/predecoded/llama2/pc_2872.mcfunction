# bne x10, x14, -168
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 2876
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2704
return 1
