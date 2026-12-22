# bge x20, x0, 12
execute store result score _rs1 alu run data get storage computer:cpu x20
data modify storage computer:cpu pc set value 4036
execute unless score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 4044
return 1
