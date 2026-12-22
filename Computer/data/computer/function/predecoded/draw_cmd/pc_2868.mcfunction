# blt x15, x0, 220
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 2872
execute if score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 3088
return 1
