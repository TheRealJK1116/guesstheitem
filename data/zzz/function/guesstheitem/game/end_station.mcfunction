$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] at @s run fill ^7 ^7 ^ ^-8 ^-8 ^ air

$execute as @e[type=text_display,tag=score_bar,tag=station_$(id)] run data modify entity @s text.extra[].color set value green

$data modify storage guesstheitem:state stations.s$(id).active set value false

$kill @e[type=marker,tag=roll,tag=station_$(id)]
