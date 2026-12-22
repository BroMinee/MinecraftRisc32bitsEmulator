# blt x19, x0, 2448
execute store result score _rs1 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 1196
execute if score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 3640
return 1
