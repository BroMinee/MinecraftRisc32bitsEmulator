# Fetch + decode + dispatch of the instruction at PC (no pre-decoded function for it)
# Input:  computer:cpu pc
# Output: None
# Update: computer:cpu instr, computer:cpu opcode, whatever the instruction updates
scoreboard players add pc_predecoded_miss alu 1

# int instr = mem.readWord(pc);
function computer:cycle/fetch with storage computer:cpu
data modify storage computer:cpu instr set from storage computer:alu result

# int opcode = SafeAdderInt.maskLowBits(instr, 7);
#!jvmtimer start _opcode_decode
data modify storage computer:cpu opcode set compute default integer computer:cpu/opcode
#!jvmtimer end _opcode_decode

function computer:debug/print_log {"message": [{"text":"Slow path at PC=","color":"yellow"},{"nbt":"pc","storage":"computer:cpu","color":"yellow"},{"text":" opcode=","color":"yellow"},{"nbt":"opcode","storage":"computer:cpu","color":"yellow"}]}

# Decode + Execute
function computer:cycle/execute_opcode
