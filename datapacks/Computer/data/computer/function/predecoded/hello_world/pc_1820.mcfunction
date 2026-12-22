# bne x14, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1824
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1844
return 1
