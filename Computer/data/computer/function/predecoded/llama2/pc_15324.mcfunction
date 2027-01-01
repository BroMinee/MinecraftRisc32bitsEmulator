# bge x10, x0, 16
execute store result score _rs1 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 15328
execute unless score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 15340
return 1
