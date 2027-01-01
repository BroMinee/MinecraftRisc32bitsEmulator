# bgeu x15, x14, 152
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 7452
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 7600
return 1
