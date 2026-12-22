# bge x14, x0, -564
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1492
execute unless score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 924
return 1
