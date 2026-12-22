# bne x22, x27, -40
execute store result score _rs1 alu run data get storage computer:cpu x22
execute store result score _rs2 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 1784
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1740
return 1
