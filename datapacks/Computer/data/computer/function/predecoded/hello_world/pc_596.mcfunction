# bne x11, x0, -296
execute store result score _rs1 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 600
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 300
return 1
