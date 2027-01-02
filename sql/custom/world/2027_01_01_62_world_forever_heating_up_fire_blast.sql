-- Heating Up (400624): "Fire Blast grants an additional stack every time it deals damage." (client 1.60.1.71619). The row let critical hits (0x2)
-- only through, so a normal Fire Blast gave nothing. Normal hits (0x1) pass now too; classic_spell_mage_heating_up drops them for every spell
-- but Fire Blast. Safe to run again.
UPDATE `spell_proc` SET `HitMask` = 0x3 WHERE `SpellId` = 400624;
