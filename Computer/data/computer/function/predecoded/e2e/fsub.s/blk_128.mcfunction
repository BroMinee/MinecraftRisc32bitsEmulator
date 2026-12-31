# 32 instructions, from pc 128 to 252
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# lui x1, 1036832768
data modify storage computer:cpu x1 set value 1036832768
# addi x1, x1, -817
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-817]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-817}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 136
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1041027072
data modify storage computer:cpu x2 set value 1041027072
# addi x2, x2, -818
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-818]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-818}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 148
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsub.s f20, f0, f1
data modify storage computer:cpu pc set value 152
data modify storage computer:cpu f20 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f20:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f0",b:"f1",c:"f1",rd:"f20"}
execute if score error stats matches 1.. run return 1
# fsub.s f19, f1, f0
data modify storage computer:cpu pc set value 156
data modify storage computer:cpu f19 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f19:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f1",b:"f0",c:"f0",rd:"f19"}
execute if score error stats matches 1.. run return 1
# lui x1, 1533730816
data modify storage computer:cpu x1 set value 1533730816
# addi x1, x1, 931
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},931]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:931}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 168
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1325334528
data modify storage computer:cpu x2 set value 1325334528
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 176
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsub.s f18, f0, f1
data modify storage computer:cpu pc set value 180
data modify storage computer:cpu f18 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f18:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f0",b:"f1",c:"f1",rd:"f18"}
execute if score error stats matches 1.. run return 1
# fsub.s f17, f1, f0
data modify storage computer:cpu pc set value 184
data modify storage computer:cpu f17 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f17:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f1",b:"f0",c:"f0",rd:"f17"}
execute if score error stats matches 1.. run return 1
# lui x1, 1129447424
data modify storage computer:cpu x1 set value 1129447424
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 192
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1017909248
data modify storage computer:cpu x2 set value 1017909248
# addi x2, x2, -1999
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1999]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1999}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 204
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsub.s f16, f0, f1
data modify storage computer:cpu pc set value 208
data modify storage computer:cpu f16 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f16:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f0",b:"f1",c:"f1",rd:"f16"}
execute if score error stats matches 1.. run return 1
# fsub.s f15, f1, f0
data modify storage computer:cpu pc set value 212
data modify storage computer:cpu f15 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f15:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f1",b:"f0",c:"f0",rd:"f15"}
execute if score error stats matches 1.. run return 1
# lui x1, -1087578112
data modify storage computer:cpu x1 set value -1087578112
# addi x1, x1, -1999
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1999]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1999}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 224
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, -1054023680
data modify storage computer:cpu x2 set value -1054023680
# addi x2, x2, -1999
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1999]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1999}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 236
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsub.s f14, f0, f1
data modify storage computer:cpu pc set value 240
data modify storage computer:cpu f14 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f14:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f0",b:"f1",c:"f1",rd:"f14"}
execute if score error stats matches 1.. run return 1
# fsub.s f13, f1, f0
data modify storage computer:cpu pc set value 244
data modify storage computer:cpu f13 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f13:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f1",b:"f0",c:"f0",rd:"f13"}
execute if score error stats matches 1.. run return 1
# lui x1, 1059905536
data modify storage computer:cpu x1 set value 1059905536
# addi x1, x1, -1999
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},-1999]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:-1999}
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 256
return 1
