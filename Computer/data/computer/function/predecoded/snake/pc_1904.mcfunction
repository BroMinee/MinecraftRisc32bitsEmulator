# bne x15, x0, 28
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1908
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1932
return 1
