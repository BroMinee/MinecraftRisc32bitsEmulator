# Read the int value of the RAM cell at _mem_word_addr into computer:alu result, unchanged if it has none
# Called as macro with storage computer:cpu (needs _mem_word_addr). One macro line: see docs/internals.md (macro cache)
$data modify storage computer:alu result set from storage computer:ram_$(_mem_word_addr) value
