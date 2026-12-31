# fsw f10, -4(x26)
data modify storage computer:alu a set from storage computer:cpu x26
data modify storage computer:alu b set value -4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 2048
return 1
