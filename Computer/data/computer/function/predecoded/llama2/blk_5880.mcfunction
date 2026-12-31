# 13 instructions, from pc 5880 to 5928
execute unless score _n_cycles Time matches 13.. run return fail
scoreboard players remove _n_cycles Time 13
scoreboard players add cycle stats 13
scoreboard players add pc_predecoded_hit alu 13
# addi x17, x13, -32
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},-32]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:-32}
data modify storage computer:cpu x17 set from storage computer:alu result
# andi x17, x17, -16
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value -16
function computer:instruction/andi
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x17, x17, 32
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},32]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x17",imm:32}
data modify storage computer:cpu x17 set from storage computer:alu result
# flw f8, 92(x2)
data modify storage computer:cpu pc set value 5892
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},92]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:92}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# flw f9, 88(x2)
data modify storage computer:cpu pc set value 5896
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},88]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:88}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# flw f18, 84(x2)
data modify storage computer:cpu pc set value 5900
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},84]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:84}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# flw f19, 80(x2)
data modify storage computer:cpu pc set value 5904
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},80]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:80}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# flw f20, 76(x2)
data modify storage computer:cpu pc set value 5908
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},76]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:76}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
# flw f21, 72(x2)
data modify storage computer:cpu pc set value 5912
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},72]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:72}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
# flw f22, 68(x2)
data modify storage computer:cpu pc set value 5916
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},68]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:68}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f22 set from storage computer:alu result
# flw f23, 64(x2)
data modify storage computer:cpu pc set value 5920
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},64]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:64}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
# flw f24, 60(x2)
data modify storage computer:cpu pc set value 5924
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},60]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:60}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
# bge x17, x13, 652
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 5932
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 6580
return 1
