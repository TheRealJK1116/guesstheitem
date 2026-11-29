$function zzz:guesstheitem/game/end_station {id:$(id)}
$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] run function zzz:guesstheitem/item_display/random_item
