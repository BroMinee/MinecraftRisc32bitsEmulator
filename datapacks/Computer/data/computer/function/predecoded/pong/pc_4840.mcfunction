# bge x30, x0, 32
execute store result score _rs1 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 4844
execute unless score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 4872
return 1
