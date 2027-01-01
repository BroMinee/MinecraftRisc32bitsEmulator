# bne x15, x0, 212
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 10784
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10992
return 1
