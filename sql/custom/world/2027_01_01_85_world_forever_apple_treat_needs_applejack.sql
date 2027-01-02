-- An Apple Treat (91738): Sergeant De Vries (955) offers it only while you carry a Thunder Applejack (247824). Ours showed it to
-- everyone, and its window opened with "The sergeant's eyes light up as he notices your bottle of Thunder Applejack..." for players
-- who have none.
-- Source: Wowhead Forever, quest 91738 (Reikku, 2026-11-06: no way to pick it up until you get the item, then go back) and item 247824
-- (Konis, 2026-09-19: "once you have the Thunder Applejack, a quest to turn it in shows up for Sergeant De Vries"); Polestar's
-- in-game check (forever-db/corrections/quests.json): without it De Vries opens only his shop. Safe to run again.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 19 AND `SourceGroup` = 0 AND `SourceEntry` = 91738;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(19,0,91738,0,0,2,0,247824,1,0,0,0,0,'','An Apple Treat only while the player carries a Thunder Applejack');
