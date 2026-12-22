# blt x15, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1860
execute if score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 1864
return 1
