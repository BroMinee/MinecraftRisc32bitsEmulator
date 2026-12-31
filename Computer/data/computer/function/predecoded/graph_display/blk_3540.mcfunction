# 25 instructions, from pc 3540 to 3636
execute unless score _n_cycles Time matches 25.. run return fail
scoreboard players remove _n_cycles Time 25
scoreboard players add cycle stats 25
scoreboard players add pc_predecoded_hit alu 25
# lw x1, 700(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 700
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x1 set from storage computer:alu result
# lw x8, 696(x2)
data modify storage computer:cpu pc set value 3544
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 696
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
# lw x9, 692(x2)
data modify storage computer:cpu pc set value 3548
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 692
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# lw x18, 688(x2)
data modify storage computer:cpu pc set value 3552
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 688
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x18 set from storage computer:alu result
# lw x19, 684(x2)
data modify storage computer:cpu pc set value 3556
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 684
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
# lw x20, 680(x2)
data modify storage computer:cpu pc set value 3560
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 680
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x20 set from storage computer:alu result
# lw x21, 676(x2)
data modify storage computer:cpu pc set value 3564
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 676
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
# lw x22, 672(x2)
data modify storage computer:cpu pc set value 3568
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 672
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x22 set from storage computer:alu result
# lw x23, 668(x2)
data modify storage computer:cpu pc set value 3572
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 668
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x23 set from storage computer:alu result
# lw x24, 664(x2)
data modify storage computer:cpu pc set value 3576
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 664
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x24 set from storage computer:alu result
# lw x25, 660(x2)
data modify storage computer:cpu pc set value 3580
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 660
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x25 set from storage computer:alu result
# lw x26, 656(x2)
data modify storage computer:cpu pc set value 3584
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 656
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x26 set from storage computer:alu result
# lw x27, 652(x2)
data modify storage computer:cpu pc set value 3588
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 652
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x27 set from storage computer:alu result
# flw f8, 636(x2)
data modify storage computer:cpu pc set value 3592
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 636
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# flw f9, 632(x2)
data modify storage computer:cpu pc set value 3596
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 632
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# flw f18, 628(x2)
data modify storage computer:cpu pc set value 3600
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 628
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# flw f19, 624(x2)
data modify storage computer:cpu pc set value 3604
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 624
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# flw f20, 620(x2)
data modify storage computer:cpu pc set value 3608
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 620
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
# flw f21, 616(x2)
data modify storage computer:cpu pc set value 3612
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 616
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
# flw f22, 612(x2)
data modify storage computer:cpu pc set value 3616
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 612
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f22 set from storage computer:alu result
# flw f23, 608(x2)
data modify storage computer:cpu pc set value 3620
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 608
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
# flw f24, 604(x2)
data modify storage computer:cpu pc set value 3624
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 604
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f24 set from storage computer:alu result
# addi x10, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x2, x2, 704
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 704
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# jalr x0, 0(x1)
data modify storage computer:cpu pc set value 3636
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set from storage computer:alu result
execute if data storage computer:alu {result: 0} run scoreboard players set done stats 1
return 1
