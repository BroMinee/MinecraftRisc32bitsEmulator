# fsw f23, 800(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 800
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f23
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 884
return 1
