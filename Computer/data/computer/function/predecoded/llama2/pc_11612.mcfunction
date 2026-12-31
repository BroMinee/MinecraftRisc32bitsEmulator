# bgeu x14, x15, 332
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 11616
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 11944
return 1
