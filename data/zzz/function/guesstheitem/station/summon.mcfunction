$kill @e[tag=station_$(id)]

$data modify storage guesstheitem:state stations.s$(id).active set value false

$execute align xyz positioned ~ ~ ~.75 summon item_display run data merge entity @s {item:{id:diamond},transformation:{scale:[16,16,0.001],left_rotation:[0,1,0,0]},brightness:{sky:15,block:15},Tags:[guesstheitem,station_$(id),new_station]}
$scoreboard players set @e[tag=new_station] station_id $(id)
tag @e[tag=new_station] remove new_station

$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] at @s run function zzz:guesstheitem/item_display/summon_interactions {id:$(id)}
