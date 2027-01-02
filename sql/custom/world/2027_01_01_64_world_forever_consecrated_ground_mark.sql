-- Consecration's hidden mark 1280353 goes on the first 4 enemies ("The first $s3 enemies who enter the area", 20924; "against the first $20924s3
-- enemies that enter your Consecration", Consecrated Ground 1310905; client 1.60.1.71619). Nothing cast it. Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` = 1280353 AND `ScriptName` = 'classic_spell_pal_consecration_mark';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (1280353, 'classic_spell_pal_consecration_mark');
