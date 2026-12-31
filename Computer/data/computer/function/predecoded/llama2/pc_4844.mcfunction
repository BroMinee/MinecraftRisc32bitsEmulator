# bne x15, x0, 428
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4848
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5272
return 1
