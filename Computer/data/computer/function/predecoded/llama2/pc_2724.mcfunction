# bne x15, x0, 280
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 2728
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3004
return 1
