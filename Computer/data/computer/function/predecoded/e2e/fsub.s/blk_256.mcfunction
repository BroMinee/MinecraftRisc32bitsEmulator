# 32 instructions, from pc 256 to 380
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# fmv.w.x f0, x1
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
data modify storage computer:cpu pc set value 268
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsub.s f12, f0, f1
data modify storage computer:cpu pc set value 272
data modify storage computer:cpu f12 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f12:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f0",b:"f1",c:"f1",rd:"f12"}
execute if score error stats matches 1.. run return 1
# fsub.s f11, f1, f0
data modify storage computer:cpu pc set value 276
data modify storage computer:cpu f11 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f11:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f1",b:"f0",c:"f0",rd:"f11"}
execute if score error stats matches 1.. run return 1
# lui x1, 1163923456
data modify storage computer:cpu x1 set value 1163923456
# addi x1, x1, 1556
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},1556]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:1556}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 288
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, -997728256
data modify storage computer:cpu x2 set value -997728256
# addi x2, x2, -1616
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1616]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1616}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 300
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsub.s f10, f0, f1
data modify storage computer:cpu pc set value 304
data modify storage computer:cpu f10 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f10:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f0",b:"f1",c:"f1",rd:"f10"}
execute if score error stats matches 1.. run return 1
# fsub.s f9, f1, f0
data modify storage computer:cpu pc set value 308
data modify storage computer:cpu f9 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f9:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f1",b:"f0",c:"f0",rd:"f9"}
execute if score error stats matches 1.. run return 1
# lui x1, 1211486208
data modify storage computer:cpu x1 set value 1211486208
# addi x1, x1, 650
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},650]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:650}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 320
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1163517952
data modify storage computer:cpu x2 set value 1163517952
# addi x2, x2, 655
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},655]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:655}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 332
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsub.s f8, f0, f1
data modify storage computer:cpu pc set value 336
data modify storage computer:cpu f8 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f8:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f0",b:"f1",c:"f1",rd:"f8"}
execute if score error stats matches 1.. run return 1
# fsub.s f7, f1, f0
data modify storage computer:cpu pc set value 340
data modify storage computer:cpu f7 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f7:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f1",b:"f0",c:"f0",rd:"f7"}
execute if score error stats matches 1.. run return 1
# lui x1, 2139070464
data modify storage computer:cpu x1 set value 2139070464
# addi x1, x1, 2047
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},2047]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:2047}
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 352
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 2134204416
data modify storage computer:cpu x2 set value 2134204416
# addi x2, x2, -1464
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-1464]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-1464}
data modify storage computer:cpu x2 set from storage computer:alu result
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 364
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsub.s f6, f0, f1
data modify storage computer:cpu pc set value 368
data modify storage computer:cpu f6 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"}}
execute if data storage computer:cpu {f6:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f0",b:"f1",c:"f1",rd:"f6"}
execute if score error stats matches 1.. run return 1
# fsub.s f5, f1, f0
data modify storage computer:cpu pc set value 372
data modify storage computer:cpu f5 set compute default float {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"f1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"f0"}}
execute if data storage computer:cpu {f5:0.0f} run function computer:instruction/fast/float_slow {op:"fsub.s",a:"f1",b:"f0",c:"f0",rd:"f5"}
execute if score error stats matches 1.. run return 1
# lui x1, -8413184
data modify storage computer:cpu x1 set value -8413184
# addi x1, x1, 2047
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},2047]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:2047}
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 384
return 1
