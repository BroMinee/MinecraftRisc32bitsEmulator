# bne x27, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 1380
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1400
return 1
