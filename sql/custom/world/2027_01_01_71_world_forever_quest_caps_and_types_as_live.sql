-- Small differences from a live client's questcache.wdb and creaturecache.wdb (1.60.1.71619, 1 January 2027; attached to issue #768 by rambodolphin13).
-- Safe to run again.

-- 1. These quests stop giving reputation at Exalted (7), like 619 of the 624 quests in the live cache. Ours had no cap.
UPDATE `quest_template` SET `RewardFactionCapIn1`=7 WHERE `RewardFactionCapIn1`=0 AND `ID` IN (212,1267,5244,6403,7795,84377,91753,93791,95144,95295,95472,96084,96773,97045,97170,97536,97883,98046,98065,98297,98391,99366);
UPDATE `quest_template` SET `RewardFactionCapIn2`=7 WHERE `RewardFactionCapIn2`=0 AND `ID` IN (93791,96773);

-- 2. Banner of the Fallen 86585 asked for Headsplitter 269185 twice: live's objective 475960 and our own earlier row 99086585 (2026_11_16_73). Live has one.
DELETE FROM `quest_objectives` WHERE `ID`=99086585 AND `QuestID`=86585;

-- 3. Creature types: Mechanical Greench is a beast (1), Winter's Little Helper is not specified (10).
UPDATE `creature_template` SET `type`=1 WHERE `entry`=15721;
UPDATE `creature_template` SET `type`=10 WHERE `entry`=15705;
