# Called every tick from kbpm:tick

# Emits ~2 glow particles per tick across a player's hitbox for 5s after hitting a glow squid
execute as @a[scores={kbpm_glow_fx=1..}] at @s run particle minecraft:glow ~ ~0.5 ~ 0.35 0.3 0.35 0.01 2 normal
execute as @a[scores={kbpm_glow_fx=1..}] run scoreboard players remove @s kbpm_glow_fx 1

# Summon a paired tiny interaction hitbox for squids that don't have one yet
execute as @e[type=minecraft:glow_squid,tag=!kbpm_has_hitbox] at @s run function kbpm:entity_modifications/glow_squid_spawn_hitbox

# Sync each hitbox strictly to its paired glow squid's kbpm_uid
execute as @e[type=minecraft:interaction,tag=kbpm_squid_feed] at @s run function kbpm:entity_modifications/glow_squid_sync_hitbox

# Default to tiny so melee hits aren't intercepted
execute as @e[type=minecraft:interaction,tag=kbpm_squid_feed] run data merge entity @s {width:0.05f,height:0.05f}

# Enlarge hitboxes near players holding an amethyst shard in their main hand
execute as @a if items entity @s weapon.mainhand minecraft:amethyst_shard at @s as @e[type=minecraft:interaction,tag=kbpm_squid_feed,distance=..6] run data merge entity @s {width:1.1f,height:1.1f}

# --- Digestion logic ---
# Decrement digest timer for any squid currently digesting shards
execute as @e[type=minecraft:glow_squid,scores={kbpm_shards=1..,kbpm_digest_t=1..}] run scoreboard players remove @s kbpm_digest_t 1

# Emit golden dust every 40 ticks while digesting
execute as @e[type=minecraft:glow_squid,scores={kbpm_shards=1..,kbpm_digest_t=1..}] at @s run function kbpm:entity_modifications/glow_squid_digest_fx

# When the 30s timer hits 0, finish digesting 1 shard
execute as @e[type=minecraft:glow_squid,scores={kbpm_shards=1..,kbpm_digest_t=..0}] at @s run function kbpm:entity_modifications/glow_squid_digest
