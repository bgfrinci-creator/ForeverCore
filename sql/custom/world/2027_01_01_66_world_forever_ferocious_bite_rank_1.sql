-- Ferocious Bite rank 1 (1328618, WoW Forever, level 24) has the tooltip and the two effects of the other ranks ("converts each extra point of
-- energy into ${$m2/100}.1 additional damage. Damage is increased by your Attack Power.") but not their script. Live: 0.037 of attack power per
-- combo point on rank 1, 157 of 157 bites (wowsims/forever, MIT, docs/evidence EV-0032). Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` = 1328618 AND `ScriptName` = 'classic_spell_dru_ferocious_bite';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (1328618, 'classic_spell_dru_ferocious_bite');
