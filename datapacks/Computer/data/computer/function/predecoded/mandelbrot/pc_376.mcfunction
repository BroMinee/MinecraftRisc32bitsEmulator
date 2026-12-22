# bne x15, x0, 496
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 380
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 872
return 1
