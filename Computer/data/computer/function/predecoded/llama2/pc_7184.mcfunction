# bne x14, x0, 216
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 7188
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 7400
return 1
