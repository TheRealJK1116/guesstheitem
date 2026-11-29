$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] if predicate {type:entity_properties,entity:this,predicate:{periodic_tick:5}} run function zzz:guesstheitem/item_display/random_item

$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] if predicate {type:entity_properties,entity:this,predicate:{periodic_tick:5}} as @a[scores={station_id=$(id)}] at @s run playsound ui.button.click ui @s

$tag @e[type=marker,tag=roll,tag=station_$(id)] remove setblock

$tag @e[type=marker,tag=roll,tag=station_$(id),limit=16,sort=furthest] add setblock

$execute as @e[type=marker,tag=setblock,tag=station_$(id),limit=4,sort=random] at @s run function zzz:guesstheitem/game/roll_marker_delete {id:$(id)}

$execute unless entity @e[type=marker,tag=roll,tag=station_$(id)] run function zzz:guesstheitem/game/start_station {id:$(id)}
