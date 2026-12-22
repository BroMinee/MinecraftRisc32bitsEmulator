# Disable the pre-decoded instructions if a store hits the code it was generated from
# Input:  computer:cpu _mem_word_addr, code_start/code_end alu (set by the program loader)
# Output: None
# Update: predecoded alu (set to 0 on a hit)
execute store result score _code_addr alu run data get storage computer:cpu _mem_word_addr
execute unless score _code_addr alu >= code_start alu run return 0
execute unless score _code_addr alu < code_end alu run return 0

scoreboard players set predecoded alu 0
function computer:debug/print_log {"message": [{"text":"predecoded code disabled: store into code at address ","color":"yellow"},{"nbt":"_mem_word_addr","storage":"computer:cpu","color":"yellow"}]}
