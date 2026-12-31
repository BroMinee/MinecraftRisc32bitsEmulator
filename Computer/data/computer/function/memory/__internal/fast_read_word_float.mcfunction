# Read the float_value of the RAM cell at _mem_addr (aligned) into computer:alu result, unchanged if it has none
# Called as macro with storage computer:cpu (needs _mem_addr). One macro line: see docs/internals.md (macro cache)
$data modify storage computer:alu result set from storage computer:ram_$(_mem_addr) float_value
