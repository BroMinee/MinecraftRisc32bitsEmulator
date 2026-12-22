# bne x13, x0, -440
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 1020
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 576
return 1
