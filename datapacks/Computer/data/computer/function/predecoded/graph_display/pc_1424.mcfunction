# bne x11, x0, 1764
execute store result score _rs1 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 1428
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3188
return 1
