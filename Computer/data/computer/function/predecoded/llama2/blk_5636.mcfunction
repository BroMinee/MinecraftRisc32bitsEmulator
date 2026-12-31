# 18 instructions, from pc 5636 to 5704
execute unless score _n_cycles Time matches 18.. run return fail
scoreboard players remove _n_cycles Time 18
scoreboard players add cycle stats 18
scoreboard players add pc_predecoded_hit alu 18
# flw f19, 64(x28)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},64]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:64}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# flw f18, 68(x28)
data modify storage computer:cpu pc set value 5640
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},68]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:68}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# flw f9, 72(x28)
data modify storage computer:cpu pc set value 5644
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},72]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:72}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# flw f8, 76(x28)
data modify storage computer:cpu pc set value 5648
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},76]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:76}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# flw f31, 80(x28)
data modify storage computer:cpu pc set value 5652
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},80]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:80}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# flw f30, 84(x28)
data modify storage computer:cpu pc set value 5656
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},84]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:84}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# flw f29, 88(x28)
data modify storage computer:cpu pc set value 5660
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},88]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:88}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# flw f28, 92(x28)
data modify storage computer:cpu pc set value 5664
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},92]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:92}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f28 set from storage computer:alu result
# flw f17, 96(x28)
data modify storage computer:cpu pc set value 5668
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},96]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:96}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f17 set from storage computer:alu result
# flw f16, 100(x28)
data modify storage computer:cpu pc set value 5672
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},100]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:100}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f16 set from storage computer:alu result
# flw f7, 104(x28)
data modify storage computer:cpu pc set value 5676
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},104]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:104}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
# flw f6, 108(x28)
data modify storage computer:cpu pc set value 5680
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},108]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:108}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
# flw f5, 112(x28)
data modify storage computer:cpu pc set value 5684
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},112]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:112}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
# flw f4, 116(x28)
data modify storage computer:cpu pc set value 5688
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},116]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:116}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# flw f3, 120(x28)
data modify storage computer:cpu pc set value 5692
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},120]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:120}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# flw f2, 124(x28)
data modify storage computer:cpu pc set value 5696
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},124]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x28",imm:124}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# addi x17, x29, 0
data modify storage computer:cpu x17 set from storage computer:cpu x29
# addi x6, x10, 0
data modify storage computer:cpu x6 set from storage computer:cpu x10
data modify storage computer:cpu pc set value 5708
return 1
