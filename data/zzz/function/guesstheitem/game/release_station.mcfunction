$tag @e[type=item_display,tag=guesstheitem,tag=station_$(id)] remove occupied
$scoreboard players reset @a[scores={station_id=$(id)}] station_id
