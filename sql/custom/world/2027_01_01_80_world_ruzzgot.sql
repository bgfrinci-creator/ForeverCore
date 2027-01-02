-- Respect the order of the ledger and shipment quests.
-- Source: ForeverCore quest text, object 630887 and Ruzzgot (3945) starter/ender rows.
UPDATE quest_template_addon SET PrevQuestID = 95325 WHERE ID = 95326 AND PrevQuestID = 0;
UPDATE quest_template_addon SET PrevQuestID = 95326 WHERE ID = 95327 AND PrevQuestID = 0;
