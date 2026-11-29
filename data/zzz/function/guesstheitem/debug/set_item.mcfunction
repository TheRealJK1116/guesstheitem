$function zzz:guesstheitem/game/end_station {id:$(id)}
$item replace entity @e[type=item_display,tag=guesstheitem,tag=station_$(id),limit=1] contents from entity @s weapon.mainhand
$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] run function zzz:guesstheitem/item_display/transform_display
