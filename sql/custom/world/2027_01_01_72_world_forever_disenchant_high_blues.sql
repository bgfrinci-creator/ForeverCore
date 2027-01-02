-- Blue (rare) armour and weapons of item level 61 and up disenchant into an empty loot window ("There is no loot").
-- Rows 50 (armour) and 51 (weapons) of the client's ItemDisenchantLoot gave Small Prismatic Shard (22448) at 99.5%. That item came with
-- The Burning Crusade and is not in the Forever client, so the loader skips the row and only the 0.5% Nexus Crystal is left.
-- On live they give one Large Brilliant Shard, like the blues of item level 56-60 (rows 44 and 45). Wowhead Forever: 159 blue items of item
-- level 61-74, 10,416 shards from 10,423 disenchants, always one; the Nexus Crystal comes at about 0.5%, which stays as it is.
-- Safe to run again.
UPDATE `disenchant_loot_template` SET `Item`=14344 WHERE `Entry` IN (50,51) AND `ItemType`=0 AND `Item`=22448;
