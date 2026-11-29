$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] run function zzz:guesstheitem/item_display/random_item

$execute as @a[scores={station_id=$(id)}] at @s run playsound entity.experience_orb.pickup ui @s

$title @a[scores={station_id=$(id)}] times 2t 2s 1s
$title @a[scores={station_id=$(id)}] title ""
$execute unless data storage guesstheitem:state all{content_mode:true} run title @a[scores={station_id=$(id)}] subtitle {text:"Guess the Item!",color:green}

$data modify storage guesstheitem:state stations.s$(id).active set value true
