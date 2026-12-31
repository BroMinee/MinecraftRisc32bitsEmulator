# bne x14, x0, -16
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 12324
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 12304
return 1
