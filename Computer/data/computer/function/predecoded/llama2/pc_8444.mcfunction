# bne x14, x0, 704
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 8448
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 9148
return 1
