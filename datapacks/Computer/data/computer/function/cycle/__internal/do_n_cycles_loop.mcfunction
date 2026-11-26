execute if score error stats matches 1.. run return 0
execute if score done stats matches 1.. run return 0
execute if score _n_cycles Time matches ..0 run return 0

function computer:cycle/do_cycle
scoreboard players remove _n_cycles Time 1
function computer:cycle/__internal/do_n_cycles_loop
