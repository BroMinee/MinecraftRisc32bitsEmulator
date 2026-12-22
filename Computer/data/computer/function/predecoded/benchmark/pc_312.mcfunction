# bne x8, x0, -296
execute store result score _rs1 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 316
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 16
return 1
