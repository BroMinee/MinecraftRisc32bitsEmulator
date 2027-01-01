# Append the character of a byte to stdout_parts, and to stdout_text
# A byte with no character (outside 32-126, newline excepted) is shown as an obfuscated X, and not added to stdout_text
# Input: computer:alu result (byte 1-255, not 10), as macro argument
# Update: computer:memory stdout_parts, computer:memory stdout_text
$execute unless data storage computer:ascii_$(result) value run return run data modify storage computer:memory stdout_parts append value {text:"X",obfuscated:true}
$data modify storage computer:memory stdout_parts append from storage computer:ascii_$(result) value
$data modify storage computer:memory stdout_char set from storage computer:ascii_$(result) value
data modify storage computer:memory concat_args set value {text: "", char: ""}
data modify storage computer:memory concat_args.text set from storage computer:memory stdout_text
data modify storage computer:memory concat_args.char set from storage computer:memory stdout_char
function computer:cycle/stdout/concat_char with storage computer:memory concat_args
