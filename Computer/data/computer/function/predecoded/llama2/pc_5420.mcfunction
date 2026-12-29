# bne x15, x0, 212
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 5424
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5632
return 1
