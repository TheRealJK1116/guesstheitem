execute if data storage guesstheitem:state stations.s1{active:true} run function zzz:guesstheitem/game/active_tick {id:1}
execute if data storage guesstheitem:state stations.s2{active:true} run function zzz:guesstheitem/game/active_tick {id:2}

execute if entity @e[type=marker,tag=roll,tag=station_1] as @e[type=item_display,tag=guesstheitem,tag=station_1] at @s positioned ~ 319 ~ run function zzz:guesstheitem/game/roll_tick {id:1}
execute if entity @e[type=marker,tag=roll,tag=station_2] as @e[type=item_display,tag=guesstheitem,tag=station_2] at @s positioned ~ 319 ~ run function zzz:guesstheitem/game/roll_tick {id:2}

execute as @e[type=interaction,tag=submit,predicate=bldp:interaction_interact] run data remove entity @s interaction
