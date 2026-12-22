# bne x5, x0, -3900
execute store result score _rs1 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 4228
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 324
return 1
