# Runs on datapack load / world initialize
scoreboard objectives add kbpm_glow_fx dummy
scoreboard objectives add kbpm_shards dummy
scoreboard objectives add kbpm_digest_t dummy
scoreboard objectives add kbpm_rng dummy
scoreboard objectives add kbpm_uid dummy

scoreboard players set #40 kbpm_rng 40

tellraw @a {"text":"[KBPM] Loaded Better Passive Mobs","color":"green"}