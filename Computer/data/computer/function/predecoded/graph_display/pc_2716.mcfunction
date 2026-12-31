# fsw f14, 352(x11)
data modify storage computer:alu a set from storage computer:cpu x11
data modify storage computer:alu b set value 352
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 2720
return 1
