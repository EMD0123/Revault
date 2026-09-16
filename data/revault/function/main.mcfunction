schedule function revault:main 1s
function revault:default_gamerules
execute as @r[advancements={revault:open=true}] run advancement revoke @s only revault:open
execute store result score gametime revault.time run time query gametime
execute as @e[type=minecraft:marker,tag=revault.vault_timer] at @s unless score gametime revault.time < @s revault.time run function revault:check
execute if score RepairMode revault.time matches 1 as @r[limit=50] at @s anchored eyes positioned ^ ^ ^ run function revault:repair
execute if score Particles revault.time matches 1 as @e[type=minecraft:marker,tag=revault.vault_timer] at @s if block ~ ~ ~ minecraft:vault[vault_state=inactive] run function revault:particle with entity @s data