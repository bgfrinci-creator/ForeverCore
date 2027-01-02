-- Illumination 20210 (client 1.60.1.71619): "After getting a critical effect from your Flash of Light, Holy Light, Light's Vigil, or Holy Shock heal
-- spell ...". The row let only Flash of Light and Holy Light through. Added: the Holy Shock heals 25914, 25913 and 25903 (family mask 0x200000).
-- Safe to run again.
UPDATE `spell_proc` SET `SpellFamilyMask0` = 0xC0200000 WHERE `SpellId` = 20210;
