$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] at @s run function zzz:guesstheitem/item_display/tick {id:$(id)}

$scoreboard players set #s$(id)_score operator 33
$scoreboard players operation #s$(id)_score operator -= #s$(id)_pixel operator
$scoreboard players operation #s$(id)_score operator -= #s$(id)_guess operator

$execute as @e[type=text_display,tag=score_bar,tag=station_$(id)] at @s run function zzz:guesstheitem/score_bar/refresh {id:$(id)}

$execute if score #s$(id)_score operator matches ..0 run function zzz:guesstheitem/game/game_over {id:$(id)}

$execute if data storage guesstheitem:state stations.s$(id){active:true} as @e[type=interaction,tag=submit,tag=station_$(id),predicate=bldp:interaction_interact] run function zzz:guesstheitem/item_submission/interact {id:$(id)}
