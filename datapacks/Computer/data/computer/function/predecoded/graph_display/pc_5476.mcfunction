# bne x10, x0, -64
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 5480
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5412
return 1
