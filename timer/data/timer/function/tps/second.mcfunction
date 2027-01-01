# A real second has just started: save the tick count, keep the last 11 (10 seconds)
execute store result storage timer:tps tick int 1 run scoreboard players get _tps_ticks Time
data modify storage timer:tps ticks append from storage timer:tps tick
execute store result score _tps_len Time run data get storage timer:tps ticks
execute if score _tps_len Time matches 12.. run data remove storage timer:tps ticks[0]
execute if score _tps_len Time matches 12.. run scoreboard players set _tps_len Time 11

scoreboard players operation _tps_w Time = _tps_len Time
scoreboard players remove _tps_w Time 1
execute if score _tps_w Time matches ..0 run return 0
execute store result score _tps_n Time run data get storage timer:tps ticks[-1]
execute store result score _tps_first Time run data get storage timer:tps ticks[0]
scoreboard players operation _tps_n Time -= _tps_first Time
execute if score _tps_n Time matches ..0 run return 0

scoreboard players set _tps_10 Time 10
scoreboard players operation _tps_x10 Time = _tps_n Time
scoreboard players operation _tps_x10 Time *= _tps_10 Time
scoreboard players operation _tps_x10 Time /= _tps_w Time
scoreboard players operation _tps_int Time = _tps_x10 Time
scoreboard players operation _tps_int Time /= _tps_10 Time
scoreboard players operation _tps_dec Time = _tps_x10 Time
scoreboard players operation _tps_dec Time %= _tps_10 Time

scoreboard players set _tps_pct Time 2000
scoreboard players operation _tps_pct Time *= _tps_w Time
scoreboard players operation _tps_pct Time /= _tps_n Time
scoreboard players remove _tps_pct Time 100

# boss bar: full at 20 TPS (value = TPS * 10, max 200), empty at 0
scoreboard players operation _tps_bar Time = _tps_x10 Time
execute if score _tps_bar Time matches 201.. run scoreboard players set _tps_bar Time 200
execute store result bossbar bromine:timer value run scoreboard players get _tps_bar Time

execute if score _tps_pct Time matches 1.. run data modify storage timer:tps status set value [{score:{name:"_tps_int",objective:"Time"},color:"red"},{text:".",color:"red"},{score:{name:"_tps_dec",objective:"Time"},color:"red"},{text:" TPS",color:"red"}]
execute if score _tps_pct Time matches 1.. run return run bossbar set bromine:timer color red
data modify storage timer:tps status set value [{score:{name:"_tps_int",objective:"Time"},color:"green"},{text:".",color:"green"},{score:{name:"_tps_dec",objective:"Time"},color:"green"},{text:" TPS",color:"green"}]
bossbar set bromine:timer color green
