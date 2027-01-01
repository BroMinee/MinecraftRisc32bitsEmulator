# bne x15, x0, 660
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 2736
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3392
return 1
