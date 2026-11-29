$function zzz:guesstheitem/game/end_station {id:$(id)}

$scoreboard players set #s$(id)_guess operator 0
$scoreboard players set #s$(id)_pixel operator 0

$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] at @s run function zzz:guesstheitem/item_display/roll {id:$(id)}
