-- Gore Drinker 1323967 (client 1.60.1.71619): "Your Enrage, Berserker Rage, Bloodrage, Death Wish, Reckless Swings, and Bloodthirst abilities cause
-- your next $m1 melee attacks to restore ${$s2}.1% of your maximum Health." Reckless Swings 1329555 never gave it. On live 26 of one warrior's 133
-- activations follow Reckless Swings (wowsims/forever EV-0304). Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` = 1329555 AND `ScriptName` = 'classic_spell_warr_gore_drinker';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (1329555, 'classic_spell_warr_gore_drinker');
