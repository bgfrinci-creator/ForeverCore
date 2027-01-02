-- Eight quests list their objectives in another order than live. The client and quest add-ons tell objectives apart by their
-- place in the list (Questie draws its tooltips that way), so for An Enticing Offer (99130) the Overgrown Duskweed showed the
-- Vial of Animal Blood line and the boars showed the Duskweed Petal line.
-- Source: Polestar's recordings of live players' quest logs (data/recorded/quests.json, builds 70425-70959), which give
-- type and count per line: 99130 is 6 then 18 (we sent 18 then 6), 99128 7 then 4, 98387 8 then 10, 1045 4 kills then the
-- item, 4182 15/10/4/1, and 437, 503, 6421 the item first, the place to explore second. For 99130 the live ruRU quest text
-- says the same: "$1oa" is the blood, "$2oa" the petals.
-- Only `Order` changes (and quest_poi.ObjectiveIndex, which follows it). StorageIndex stays, so saved progress is untouched.
-- Safe to run again.
UPDATE `quest_objectives` SET `Order` = CASE
  WHEN `QuestID` = 99130 AND `ObjectID` = 286215 THEN 0 -- Vial of Animal Blood
  WHEN `QuestID` = 99130 AND `ObjectID` = 286214 THEN 1 -- Duskweed Petal
  WHEN `QuestID` = 99128 AND `ObjectID` = 285    THEN 0
  WHEN `QuestID` = 99128 AND `ObjectID` = 735    THEN 1
  WHEN `QuestID` = 98387 AND `ObjectID` = 280841 THEN 0
  WHEN `QuestID` = 98387 AND `ObjectID` = 280839 THEN 1
  WHEN `QuestID` = 1045  AND `ObjectID` = 3932   THEN 0
  WHEN `QuestID` = 1045  AND `ObjectID` = 5388   THEN 1
  WHEN `QuestID` = 4182  AND `ObjectID` = 7041   THEN 2
  WHEN `QuestID` = 4182  AND `ObjectID` = 7044   THEN 3
  WHEN `QuestID` = 437   AND `ObjectID` = 3622   THEN 0
  WHEN `QuestID` = 503   AND `ObjectID` = 3704   THEN 0
  WHEN `QuestID` = 6421  AND `ObjectID` = 16581  THEN 0
  ELSE `Order` END
WHERE `QuestID` IN (437, 503, 1045, 4182, 6421, 98387, 99128, 99130);

UPDATE `quest_poi` `p` JOIN `quest_objectives` `o` ON `o`.`ID` = `p`.`QuestObjectiveID` AND `o`.`QuestID` = `p`.`QuestID`
SET `p`.`ObjectiveIndex` = `o`.`Order`
WHERE `p`.`QuestID` IN (437, 503, 1045, 4182, 6421, 98387, 99128, 99130);
