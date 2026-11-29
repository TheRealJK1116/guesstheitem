$data modify storage guesstheitem:state stations.s$(id).active set value false
$kill @e[tag=station_$(id)]
$scoreboard players reset @a[scores={station_id=$(id)}] station_id
