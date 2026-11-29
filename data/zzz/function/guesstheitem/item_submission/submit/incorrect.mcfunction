$title @a[scores={station_id=$(id)}] times 2t 2s 1s

$title @a[scores={station_id=$(id)}] title ""
$title @a[scores={station_id=$(id)}] subtitle {text:"Wrong Item!",color:red}

$execute as @a[scores={station_id=$(id)}] at @s run playsound block.glass.break ui @s

$scoreboard players add #s$(id)_guess operator 4
