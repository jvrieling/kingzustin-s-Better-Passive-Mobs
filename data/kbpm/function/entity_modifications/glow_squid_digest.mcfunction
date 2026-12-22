# Consume 1 queued shard and drop 1 glowstone dust
scoreboard players remove @s kbpm_shards 1
playsound minecraft:block.amethyst_block.chime neutral @a ~ ~ ~ 1 1.2
summon minecraft:item ~ ~0.2 ~ {Item:{id:"minecraft:glowstone_dust",count:1}}

# Poof 30 gold dust particles around the newly spawned item (0 speed)
execute positioned ~ ~0.2 ~ run particle minecraft:dust{color:[1.0,0.84,0.0],scale:1.0} ~ ~ ~ 0.25 0.25 0.25 0 30 normal

# Roll 1 in 30 chance for a baby glow squid if fewer than 10 are within 10 blocks
execute store result score #count kbpm_rng if entity @e[type=minecraft:glow_squid,distance=..10]
execute if score #count kbpm_rng matches ..9 store result score #roll kbpm_rng run random value 1..30
execute if score #count kbpm_rng matches ..9 if score #roll kbpm_rng matches 1 run summon minecraft:glow_squid ~ ~ ~ {Age:-24000,Tags:["kbpm_squid_baby","kbpm_has_hitbox"]}

# Restart the 30s timer if the squid still has more shards to digest
execute if score @s kbpm_shards matches 1.. run scoreboard players set @s kbpm_digest_t 600