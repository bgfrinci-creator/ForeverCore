-- Mutilate: both strikes take the poison bonus from the poisons on the target at the cast, not from one the first strike puts up
-- (wowsims/forever, MIT, docs/evidence EV-0223). The script looks once for both. Safe to run again.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_rog_mutilate';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(399956, 'classic_spell_rog_mutilate'),
(1241582, 'classic_spell_rog_mutilate'),
(1241584, 'classic_spell_rog_mutilate'),
(1310707, 'classic_spell_rog_mutilate');
