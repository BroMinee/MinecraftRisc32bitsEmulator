# bne x12, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 724
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 744
return 1
