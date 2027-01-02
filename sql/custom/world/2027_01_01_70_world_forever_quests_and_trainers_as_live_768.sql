-- Quests, trainers and one vendor as live has them (issue #768).
-- Source: questcache.wdb / creaturecache.wdb of a live client (1.60.1.71619, 1 January 2027; 624 quests, 930 creatures), attached to the issue and read
-- field by field; trainer windows, a shop and a quest giver recorded on live by the reporter; Wowhead Forever where named. Safe to run again.

-- 1. Accept and complete sound. All 624 live quests send 890 / 878; ours had none on 29 of them. INFERRED: the same two sounds for the other Forever
--    quests (86000 and up) without any, 766 in all, as the reporter suspected.
UPDATE `quest_template` SET `AcceptedSoundKitID`=890, `CompleteSoundKitID`=878 WHERE `AcceptedSoundKitID`=0 AND `CompleteSoundKitID`=0 AND (`ID`>=86000 OR `ID` IN (78143,79096,82208,84377));

-- 2. Which of a quest's reputations do not spill over to the other factions of the side.
UPDATE `quest_template` SET `RewardFactionFlags`=0 WHERE `ID` IN (86585,86667,86758,98067,99050);
UPDATE `quest_template` SET `RewardFactionFlags`=1 WHERE `ID` IN (91753,92481,98046,98065,98391);
UPDATE `quest_template` SET `RewardFactionFlags`=3 WHERE `ID` IN (182,3361);

-- 3. Past Due 96800 gives no more reputation from Honored on.
UPDATE `quest_template` SET `RewardFactionCapIn1`=5 WHERE `ID`=96800;

-- 4. Snowbound 86667 pays no money (the live quest data and Wowhead Forever agree); it has no quest_classic_money row, so ours paid by difficulty.
UPDATE `quest_template` SET `RewardMoneyDifficulty`=0 WHERE `ID`=86667;

-- 5. Sentinel Kyra Starsong 2081 in Dolanaar also offers Seek Redemption! 489 (recorded on live; Wowhead Forever lists her too).
DELETE FROM `creature_queststarter` WHERE `id`=2081 AND `quest`=489;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (2081,489,71619);

-- 6. Ripped Missive 265476 starts quest 94490, but nothing dropped it and nobody took the quest. Wowhead Forever: Commander Haalien 253622 drops it
--    (2635 of 5102 kills) and no other creature does; Elegael Thornpaw 257944 ends the quest.
DELETE FROM `creature_loot_template` WHERE `Entry`=253622 AND `ItemType`=0 AND `Item`=265476;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(253622,0,265476,51.65,0,1,0,1,1,'Ripped Missive (Wowhead Forever: 2635 of 5102 kills)');
DELETE FROM `creature_questender` WHERE `id`=257944 AND `quest`=94490;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257944,94490,71619);

-- 7. Maginor Dumas 331 and Zayus 5994 taught an old list of their own. Live: Maginor teaches the mage list 1 (all 148 spells recorded from him have its
--    costs and levels). Zayus: all 173 spells Wowhead Forever lists for him are in the priest list 8, 12 of them were missing from his own.
UPDATE `creature_trainer` SET `TrainerID`=1 WHERE `CreatureID`=331 AND `TrainerID`=1000331;
UPDATE `creature_trainer` SET `TrainerID`=8 WHERE `CreatureID`=5994 AND `TrainerID`=1005994;

-- 8. Character level a profession rank asks for, at the four trainers recorded on live: Journeyman Cook none (1430, 6286), Journeyman Fishing 10 (1651),
--    Apprentice Tailoring 1 and Journeyman Tailoring 10 (251991, list 388).
UPDATE `trainer_spell` SET `ReqLevel`=0 WHERE `SpellId`=3102 AND `TrainerId` IN (1001430,1006286);
UPDATE `trainer_spell` SET `ReqLevel`=10 WHERE (`SpellId`=7731 AND `TrainerId`=1001651) OR (`SpellId`=3909 AND `TrainerId`=388);
UPDATE `trainer_spell` SET `ReqLevel`=1 WHERE `SpellId`=3908 AND `TrainerId`=388;

-- 9. Nyalah Brightfire 257006 does not sell the recipes 6325, 6326 and 6328 (her live shop and Wowhead Forever: the other 12 items only).
DELETE FROM `npc_vendor` WHERE `entry`=257006 AND `item` IN (6325,6326,6328);

-- 10. Name from the live creature data.
UPDATE `creature_template` SET `name`='Dolanaar Sentinel' WHERE `entry`=3571;
