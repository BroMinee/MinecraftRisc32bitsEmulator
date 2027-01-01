# bne x15, x0, 332
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 9796
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10124
return 1
