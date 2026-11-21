-- mod-temucraft-camping: camp features are crafted by professions now (recipes 95030-95035, from skill 20):
-- Leatherworking the Camp Tent, Blacksmithing the Sharpening Wheel, Inscription the Incense Candle, Mining
-- (smelting window) the Lodestone, Alchemy the Mana Well, Tailoring the Camp Chair and the Meditation Cushion,
-- Enchanting the Enchanted Drum, First Aid the First Aid Kit, Cooking the Fish Bowl, Engineering the Vendor Bot. Every trainer of the profession
-- teaches it. The vendors no longer sell them. Re-runnable.
SET @FeatureItem := 601670;
SET @BuffSpell := 95021;
DELETE FROM `npc_vendor` WHERE `item` BETWEEN @FeatureItem AND @FeatureItem+10;
DELETE FROM `trainer_spell` WHERE `SpellId` BETWEEN @BuffSpell+9 AND @BuffSpell+19;
INSERT INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT t.`Id`, r.`spell`, 500, r.`skill`, 20, 0, 0, 0, 5, 0
FROM `trainer` t
JOIN (SELECT @BuffSpell+9 AS `spell`, 165 AS `skill` UNION ALL SELECT @BuffSpell+10, 164 UNION ALL SELECT @BuffSpell+11, 773
      UNION ALL SELECT @BuffSpell+12, 186 UNION ALL SELECT @BuffSpell+13, 171 UNION ALL SELECT @BuffSpell+14, 197
      UNION ALL SELECT @BuffSpell+15, 333 UNION ALL SELECT @BuffSpell+16, 197 UNION ALL SELECT @BuffSpell+17, 129 UNION ALL SELECT @BuffSpell+18, 185
      UNION ALL SELECT @BuffSpell+19, 202) r ON r.`skill` = t.`Requirement`
WHERE t.`Type` = 2;
