# bne x29, x0, 2624
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1464
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4084
return 1
