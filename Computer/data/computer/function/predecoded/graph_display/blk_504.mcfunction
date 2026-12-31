# 32 instructions, from pc 504 to 628
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f12, 1420(x15)
data modify storage computer:cpu pc set value 508
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1420
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f11, 1424(x15)
data modify storage computer:cpu pc set value 516
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1424
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f0, 1440(x15)
data modify storage computer:cpu pc set value 524
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1440
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f7, 1448(x15)
data modify storage computer:cpu pc set value 532
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1448
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f1, 1452(x15)
data modify storage computer:cpu pc set value 540
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1452
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f6, 1436(x15)
data modify storage computer:cpu pc set value 548
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1436
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f5, 1460(x15)
data modify storage computer:cpu pc set value 556
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1460
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f4, 1464(x15)
data modify storage computer:cpu pc set value 564
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1464
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# lui x30, 8192
data modify storage computer:cpu x30 set value 8192
# lui x26, 8192
data modify storage computer:cpu x26 set value 8192
# lui x25, 8192
data modify storage computer:cpu x25 set value 8192
# lui x24, 8192
data modify storage computer:cpu x24 set value 8192
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f28, 1428(x30)
data modify storage computer:cpu pc set value 588
data modify storage computer:alu a set from storage computer:cpu x30
data modify storage computer:alu b set value 1428
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f28 set from storage computer:alu result
# flw f17, 1432(x26)
data modify storage computer:cpu pc set value 592
data modify storage computer:alu a set from storage computer:cpu x26
data modify storage computer:alu b set value 1432
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f17 set from storage computer:alu result
# flw f16, 1508(x25)
data modify storage computer:cpu pc set value 596
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value 1508
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f16 set from storage computer:alu result
# flw f2, 1408(x24)
data modify storage computer:cpu pc set value 600
data modify storage computer:alu a set from storage computer:cpu x24
data modify storage computer:alu b set value 1408
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# flw f3, 1468(x15)
data modify storage computer:cpu pc set value 604
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1468
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# addi x19, x12, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 64
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
# slli x17, x5, 2
data modify storage computer:cpu x17 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},"right":536870912},"right":2},-2147483648]}]}
# addi x31, x2, 336
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 336
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# add x17, x17, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/add
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x29, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
# lui x23, 8192
data modify storage computer:cpu x23 set value 8192
data modify storage computer:cpu pc set value 632
return 1
