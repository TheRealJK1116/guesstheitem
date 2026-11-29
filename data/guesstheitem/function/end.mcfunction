execute as @e[type=item_display,tag=guesstheitem] at @s run fill ^7 ^7 ^ ^-8 ^-8 ^ air

execute as @e[type=text_display,tag=score_bar] run data modify entity @s text.extra[].color set value green

kill @e[type=marker,tag=roll]

data modify storage guesstheitem:state stations.s1.active set value false
data modify storage guesstheitem:state stations.s2.active set value false

tag @e[type=item_display,tag=guesstheitem] remove occupied

scoreboard players reset @a station_id
