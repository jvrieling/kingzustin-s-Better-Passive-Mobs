# Revoke immediately so repeated feeding works
advancement revoke @s only kbpm:hand_feed_glow_squid

# Tag the interacting player for target-scoped messaging
tag @s add kbpm_feed_actor

# Check the clicked hitbox's squid; branch cleanly to either full or accept
execute at @s as @e[type=minecraft:interaction,tag=kbpm_squid_feed,nbt={interaction:{}},distance=..6,sort=nearest,limit=1] at @s if entity @e[type=minecraft:glow_squid,distance=..1.5,sort=nearest,limit=1,scores={kbpm_shards=40..}] run function kbpm:entity_modifications/glow_squid_full
execute at @s as @e[type=minecraft:interaction,tag=kbpm_squid_feed,nbt={interaction:{}},distance=..6,sort=nearest,limit=1] at @s unless entity @e[type=minecraft:glow_squid,distance=..1.5,sort=nearest,limit=1,scores={kbpm_shards=40..}] run function kbpm:entity_modifications/glow_squid_feed_accept

# Always clean up the actor tag
tag @s remove kbpm_feed_actor