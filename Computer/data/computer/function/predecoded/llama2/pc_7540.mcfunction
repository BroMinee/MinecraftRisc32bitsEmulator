# bne x15, x0, 160
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 7544
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 7700
return 1
