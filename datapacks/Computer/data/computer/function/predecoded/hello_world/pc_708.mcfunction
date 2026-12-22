# bne x13, x0, -452
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 712
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 256
return 1
