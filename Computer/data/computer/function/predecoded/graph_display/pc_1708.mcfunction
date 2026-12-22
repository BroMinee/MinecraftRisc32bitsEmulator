# bne x31, x0, 2524
execute store result score _rs1 alu run data get storage computer:cpu x31
data modify storage computer:cpu pc set value 1712
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4232
return 1
