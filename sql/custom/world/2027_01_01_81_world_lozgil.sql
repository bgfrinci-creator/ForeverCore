-- Require both the recovered cargo and the rescue before Twice Misplaced Trust.
-- Source: ForeverCore quest_template.RewardNextQuest for 97328/97331 and offer text of 97332.
UPDATE quest_template_addon
SET NextQuestID = 97332, ExclusiveGroup = -97328
WHERE ID IN (97328, 97331) AND NextQuestID = 0 AND ExclusiveGroup = 0;
