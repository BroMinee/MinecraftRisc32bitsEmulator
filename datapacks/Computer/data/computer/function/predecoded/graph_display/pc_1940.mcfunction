# bne x29, x0, 1264
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1944
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3204
return 1
