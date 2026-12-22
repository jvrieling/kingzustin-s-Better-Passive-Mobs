# Consume 1 shard from the interacting player (outside Creative), play eat sound, and buff/queue
execute as @a[tag=kbpm_feed_actor,limit=1] unless entity @s[gamemode=creative] run clear @s minecraft:amethyst_shard 1
execute as @a[tag=kbpm_feed_actor,limit=1] run effect give @s minecraft:glowing 5 0 true
execute as @a[tag=kbpm_feed_actor,limit=1] run effect give @s minecraft:regeneration 5 0 true
execute as @a[tag=kbpm_feed_actor,limit=1] run scoreboard players set @s kbpm_glow_fx 100

playsound minecraft:entity.generic.eat neutral @a ~ ~ ~ 1 1
execute at @s run function kbpm:entity_modifications/glow_squid_buff