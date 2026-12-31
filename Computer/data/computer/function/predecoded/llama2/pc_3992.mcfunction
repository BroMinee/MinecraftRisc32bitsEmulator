# bne x15, x0, 56
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3996
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4048
return 1
