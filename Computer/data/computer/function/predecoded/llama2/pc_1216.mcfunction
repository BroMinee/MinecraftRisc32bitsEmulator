# fsw f10, 0(x9)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fast/fsw
data modify storage computer:cpu pc set value 1220
return 1
