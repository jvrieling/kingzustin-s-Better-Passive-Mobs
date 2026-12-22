effect give @s minecraft:glowing 5 0 true
effect give @s minecraft:regeneration 5 0 true

# Prevent despawning once fed (never unset)
data modify entity @s PersistenceRequired set value 1b

scoreboard players add @s kbpm_shards 1
# Start the 30s (600 tick) timer only if the squid isn't already mid-digest
execute unless score @s kbpm_digest_t matches 1.. run scoreboard players set @s kbpm_digest_t 600