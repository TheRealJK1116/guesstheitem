$function zzz:guesstheitem/game/end_station {id:$(id)}

# Give the debugger the station so they can use its submission box.
$function zzz:guesstheitem/game/release_station {id:$(id)}
$scoreboard players set @s station_id $(id)
$tag @e[type=item_display,tag=guesstheitem,tag=station_$(id)] add occupied

$scoreboard players set #s$(id)_guess operator 0
$scoreboard players set #s$(id)_pixel operator 0

$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] at @s run fill ^7 ^7 ^ ^-8 ^-8 ^ bedrock

$item replace entity @e[type=item_display,tag=guesstheitem,tag=station_$(id),limit=1] contents from entity @s weapon.mainhand
$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] run function zzz:guesstheitem/item_display/transform_display

$data modify storage guesstheitem:state stations.s$(id).active set value true
