-- Arcane Shot's share of ranged attack power fell with its damage in the hotfix of 4 December 2026 ("Damage on all ranks of Arcane Shot reduced by
-- approximately 30%"): 0.15 -> 0.105. Measured on the same hunters before and after it (wowsims/forever, MIT, docs/evidence EV-0068). The base
-- damage already has the hotfixed value. Safe to run again.
UPDATE `forever_spell_ap_share` SET `ap_share` = 0.105 WHERE `effect_index` = 0 AND `spell_id` IN (3044, 14281, 14282, 14283, 14284, 14285, 14286, 14287);
