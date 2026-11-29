# When run from a command block or the console, act on the nearest player.
execute unless entity @s[type=player] as @p[distance=..64] at @s run function guesstheitem:start
execute unless entity @s[type=player] run return fail

function zzz:guesstheitem/game/assign_station

execute if score @s station_id matches 1 run function zzz:guesstheitem/game/begin_station {id:1}
execute if score @s station_id matches 2 run function zzz:guesstheitem/game/begin_station {id:2}
