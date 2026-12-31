# bne x15, x0, 64
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 6840
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 6900
return 1
