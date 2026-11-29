$title @a[scores={station_id=$(id)}] times 2t 2s 1s

$title @a[scores={station_id=$(id)}] title ""
$title @a[scores={station_id=$(id)}] subtitle {text:"Correct!",color:green}

$data modify storage guesstheitem:temp all.item_string set string entity @e[type=item_display,tag=guesstheitem,tag=station_$(id),limit=1] item.id 10
$tellraw @a[scores={station_id=$(id)}] [{text:"The item was ",color:yellow},{storage:"guesstheitem:temp",nbt:"all.item_string",interpret:true,color:aqua}]
data remove storage guesstheitem:temp all.item_string

$tellraw @a[scores={station_id=$(id)}] [{text:"You won with a score of ",color:yellow},{score:{name:"#s$(id)_score",objective:operator},color:aqua}]

$execute as @a[scores={station_id=$(id)}] at @s run playsound entity.player.levelup ui @s

$execute as @e[type=item_display,tag=guesstheitem,tag=station_$(id)] at @s run fill ^7 ^7 ^ ^-8 ^-8 ^ air replace bedrock destroy

$function zzz:guesstheitem/game/end_station {id:$(id)}
$function zzz:guesstheitem/game/release_station {id:$(id)}
