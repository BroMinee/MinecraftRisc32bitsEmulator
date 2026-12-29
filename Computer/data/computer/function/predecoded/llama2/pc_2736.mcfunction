# bne x22, x21, -64
execute store result score _rs1 alu run data get storage computer:cpu x22
execute store result score _rs2 alu run data get storage computer:cpu x21
data modify storage computer:cpu pc set value 2740
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2672
return 1
