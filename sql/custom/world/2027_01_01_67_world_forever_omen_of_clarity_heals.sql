-- Omen of Clarity 16864 (client 1.60.1.71619): "Your spells and attacks have a chance to grant you Clearcasting", client proc flags 0x14014. The row
-- had no helpful spells (0x4000) and no heals (spell type 2). Live, 2 a minute on the cast time: Regrowth 69 of 1,087, Rejuvenation 37.3 of 876,
-- Swiftmend 16.7 of 343, Wild Growth one roll a target (wowsims/forever, MIT, docs/evidence EV-0020). classic_spell_dru_omen_of_clarity keeps a
-- helpful spell out of it while the druid is not in combat. Safe to run again.
UPDATE `spell_proc` SET `ProcFlags` = 0x14014, `SpellTypeMask` = 7 WHERE `SpellId` = 16864;
