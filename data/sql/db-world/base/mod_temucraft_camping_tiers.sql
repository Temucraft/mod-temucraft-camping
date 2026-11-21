-- mod-temucraft-camping: camping tiers (stronger camp items at skill 140 and 300), bigger campfires
-- (5 and 10 camp features, Cooking 140/300) and herb/ore growers (Alchemy / Mining, skill 20/140/300). Recipes 95280-95307.
-- Re-runnable.
SET @DummySpell := 18282;
SET @TierSpell := 95280;
SET @TierItem := 602020;
SET @TierObject := 602060;
SET @GrowerLoot := 9602062;
DELETE FROM `item_template` WHERE `entry` BETWEEN @TierItem AND @TierItem+27;
INSERT INTO `item_template` (`entry`, `class`, `subclass`, `SoundOverrideSubclass`, `name`, `displayid`, `Quality`,
    `BuyCount`, `BuyPrice`, `SellPrice`, `InventoryType`, `ItemLevel`, `RequiredLevel`, `maxcount`, `stackable`,
    `spellid_1`, `spelltrigger_1`, `spellcharges_1`, `spellcooldown_1`, `bonding`, `description`, `Material`, `ScriptName`,
    `VerifiedBuild`) VALUES
(@TierItem, 0, 8, -1, 'Sturdy Camp Tent', 3568, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there tops your rested experience up to 7.5% of your level. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+10, 0, 8, -1, 'Masterwork Camp Tent', 3568, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there tops your rested experience up to 10% of your level. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+1, 0, 8, -1, 'Sturdy Sharpening Wheel', 7450, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +51 Strength for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+11, 0, 8, -1, 'Masterwork Sharpening Wheel', 7450, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +68 Strength for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+2, 0, 8, -1, 'Sturdy Incense Candle', 7451, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +37 Intellect for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+12, 0, 8, -1, 'Masterwork Incense Candle', 7451, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +50 Intellect for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+3, 0, 8, -1, 'Sturdy Lodestone', 7452, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +135 attack power for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+13, 0, 8, -1, 'Masterwork Lodestone', 7452, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +180 attack power for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+4, 0, 8, -1, 'Sturdy Mana Well', 7718, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there restores 43 mana every 5 sec for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+14, 0, 8, -1, 'Masterwork Mana Well', 7718, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there restores 58 mana every 5 sec for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+5, 0, 8, -1, 'Sturdy Camp Chair', 9636, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +3% critical strike chance for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+15, 0, 8, -1, 'Masterwork Camp Chair', 9636, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +4% critical strike chance for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+6, 0, 8, -1, 'Sturdy Enchanted Drum', 7451, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +462 armor, +19 all stats and +33 all resistances for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+16, 0, 8, -1, 'Masterwork Enchanted Drum', 7451, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +616 armor, +26 all stats and +44 all resistances for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+7, 0, 8, -1, 'Sturdy Meditation Cushion', 9636, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +48 Spirit for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+17, 0, 8, -1, 'Masterwork Meditation Cushion', 9636, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +64 Spirit for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+8, 0, 8, -1, 'Sturdy First Aid Kit', 7718, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +45 Stamina for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+18, 0, 8, -1, 'Masterwork First Aid Kit', 7718, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +60 Stamina for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+9, 0, 8, -1, 'Sturdy Fish Bowl', 7452, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +12% all stats for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+19, 0, 8, -1, 'Masterwork Fish Bowl', 7452, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: resting there grants +16% all stats for 30 min. Stronger than the plain one.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+20, 0, 8, -1, 'Sturdy Campfire', 7451, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Builds a campfire that holds up to 5 camp features, for 30 min. You can cook at it.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+21, 0, 8, -1, 'Grand Campfire', 7451, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Builds a campfire that holds up to 10 camp features, for 30 min. You can cook at it.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+22, 0, 8, -1, 'Herb Planter', 7718, 1, 1, 15000, 3750, 0, 20, 5, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: after 10 minutes it can be harvested for herbs.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+23, 0, 8, -1, 'Sturdy Herb Planter', 7718, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: after 10 minutes it can be harvested for herbs.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+24, 0, 8, -1, 'Masterwork Herb Planter', 7718, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: after 10 minutes it can be harvested for herbs.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+25, 0, 8, -1, 'Ore Extractor', 7452, 1, 1, 15000, 3750, 0, 20, 5, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: after 10 minutes it can be harvested for ore.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+26, 0, 8, -1, 'Sturdy Ore Extractor', 7452, 2, 1, 40000, 10000, 0, 35, 20, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: after 10 minutes it can be harvested for ore.', -1, 'item_temucraft_camp_feature', 0),
(@TierItem+27, 0, 8, -1, 'Masterwork Ore Extractor', 7452, 3, 1, 90000, 22500, 0, 65, 40, 0, 5, @DummySpell, 0, 0, -1, 0, 'Set it up by a campfire: after 10 minutes it can be harvested for ore.', -1, 'item_temucraft_camp_feature', 0);

DELETE FROM `gameobject_template` WHERE `entry` BETWEEN @TierObject AND @TierObject+7;
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`,
    `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`,
    `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`,
    `Data23`, `AIName`, `ScriptName`, `VerifiedBuild`) VALUES
(@TierObject, 8, 6744, 'Sturdy Campfire', '', '', '', 1.0, 4,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0, '', '', 0),
(@TierObject+1, 8, 7748, 'Grand Campfire', '', '', '', 0.8, 4,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0, '', '', 0),
(@TierObject+2, 3, 8559, 'Herb Planter', '', '', '', 0.8, 1691,@TierObject+2,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0, '', '', 0),
(@TierObject+3, 3, 8559, 'Sturdy Herb Planter', '', '', '', 0.8, 1691,@TierObject+3,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0, '', '', 0),
(@TierObject+4, 3, 8559, 'Masterwork Herb Planter', '', '', '', 0.8, 1691,@TierObject+4,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0, '', '', 0),
(@TierObject+5, 3, 291, 'Ore Extractor', '', '', '', 0.6, 1691,@TierObject+5,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0, '', '', 0),
(@TierObject+6, 3, 291, 'Sturdy Ore Extractor', '', '', '', 0.6, 1691,@TierObject+6,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0, '', '', 0),
(@TierObject+7, 3, 291, 'Masterwork Ore Extractor', '', '', '', 0.6, 1691,@TierObject+7,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0, '', '', 0);

DELETE FROM `gameobject_loot_template` WHERE `Entry` BETWEEN @TierObject+2 AND @TierObject+7;
INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(@TierObject+2, 2447, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+2, 765, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+2, 2450, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+2, 785, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+2, 2452, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+3, 3356, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+3, 3818, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+3, 3821, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+3, 3358, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+3, 8838, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+4, 22785, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+4, 22786, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+4, 22789, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+4, 22787, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+4, 22790, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+5, 2770, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+5, 2771, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+5, 2775, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+6, 2772, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+6, 3858, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+6, 7911, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+7, 23424, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+7, 23425, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+7, 23426, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@TierObject+2, @GrowerLoot, @GrowerLoot, 100, 0, 1, 0, 1, 1, 'camp grower: second pick'),
(@TierObject+3, @GrowerLoot+1, @GrowerLoot+1, 100, 0, 1, 0, 1, 1, 'camp grower: second pick'),
(@TierObject+4, @GrowerLoot+2, @GrowerLoot+2, 100, 0, 1, 0, 1, 1, 'camp grower: second pick'),
(@TierObject+5, @GrowerLoot+3, @GrowerLoot+3, 100, 0, 1, 0, 1, 1, 'camp grower: second pick'),
(@TierObject+6, @GrowerLoot+4, @GrowerLoot+4, 100, 0, 1, 0, 1, 1, 'camp grower: second pick'),
(@TierObject+7, @GrowerLoot+5, @GrowerLoot+5, 100, 0, 1, 0, 1, 1, 'camp grower: second pick');
DELETE FROM `reference_loot_template` WHERE `Entry` BETWEEN @GrowerLoot AND @GrowerLoot+5;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(@GrowerLoot, 2447, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot, 765, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot, 2450, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot, 785, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot, 2452, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+1, 3356, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+1, 3818, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+1, 3821, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+1, 3358, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+1, 8838, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+2, 22785, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+2, 22786, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+2, 22789, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+2, 22787, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+2, 22790, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+3, 2770, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+3, 2771, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+3, 2775, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+4, 2772, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+4, 3858, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+4, 7911, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+5, 23424, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+5, 23425, 0, 0, 0, 1, 1, 2, 4, 'camp grower'),
(@GrowerLoot+5, 23426, 0, 0, 0, 1, 1, 2, 4, 'camp grower');

DELETE FROM `trainer_spell` WHERE `SpellId` BETWEEN @TierSpell AND @TierSpell+27;
INSERT INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT t.`Id`, r.`spell`, r.`cost`, r.`skill`, r.`rank`, 0, 0, 0, r.`lvl`, 0
FROM `trainer` t
JOIN (
SELECT @TierSpell AS `spell`, 165 AS `skill`, 140 AS `rank`, 5000 AS `cost`, 20 AS `lvl`
      UNION ALL SELECT @TierSpell+1, 165, 300, 20000, 40
      UNION ALL SELECT @TierSpell+2, 164, 140, 5000, 20
      UNION ALL SELECT @TierSpell+3, 164, 300, 20000, 40
      UNION ALL SELECT @TierSpell+4, 773, 140, 5000, 20
      UNION ALL SELECT @TierSpell+5, 773, 300, 20000, 40
      UNION ALL SELECT @TierSpell+6, 186, 140, 5000, 20
      UNION ALL SELECT @TierSpell+7, 186, 300, 20000, 40
      UNION ALL SELECT @TierSpell+8, 171, 140, 5000, 20
      UNION ALL SELECT @TierSpell+9, 171, 300, 20000, 40
      UNION ALL SELECT @TierSpell+10, 197, 140, 5000, 20
      UNION ALL SELECT @TierSpell+11, 197, 300, 20000, 40
      UNION ALL SELECT @TierSpell+12, 333, 140, 5000, 20
      UNION ALL SELECT @TierSpell+13, 333, 300, 20000, 40
      UNION ALL SELECT @TierSpell+14, 197, 140, 5000, 20
      UNION ALL SELECT @TierSpell+15, 197, 300, 20000, 40
      UNION ALL SELECT @TierSpell+16, 129, 140, 5000, 20
      UNION ALL SELECT @TierSpell+17, 129, 300, 20000, 40
      UNION ALL SELECT @TierSpell+18, 185, 140, 5000, 20
      UNION ALL SELECT @TierSpell+19, 185, 300, 20000, 40
      UNION ALL SELECT @TierSpell+20, 185, 140, 5000, 20
      UNION ALL SELECT @TierSpell+21, 185, 300, 20000, 40
      UNION ALL SELECT @TierSpell+22, 171, 20, 500, 5
      UNION ALL SELECT @TierSpell+23, 171, 140, 5000, 20
      UNION ALL SELECT @TierSpell+24, 171, 300, 20000, 40
      UNION ALL SELECT @TierSpell+25, 186, 20, 500, 5
      UNION ALL SELECT @TierSpell+26, 186, 140, 5000, 20
      UNION ALL SELECT @TierSpell+27, 186, 300, 20000, 40
) r ON r.`skill` = t.`Requirement`
WHERE t.`Type` = 2;
