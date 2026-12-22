# bne x29, x0, 1980
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1872
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3848
return 1
