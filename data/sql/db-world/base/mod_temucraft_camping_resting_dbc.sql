-- mod-temucraft-camping: the "Resting" buff shown while resting at a camp (spell 95019, made by
-- tools/resting_spell.py; the client has the same row in patch-T). Re-runnable.
DELETE FROM `spell_dbc` WHERE `ID` = 95019;
INSERT INTO `spell_dbc` VALUES
(95019,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,101,0,0,0,0,9,0,0,0,0,0,6,0.0,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,0,0,6,0,0,1,0,0,0.0,0.0,0.0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,4,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,11,0,0,'Resting','','','','','','','','','','','','','','','',16712190,'','','','','','','','','','','','','','','','',16712172,'Resting by a campfire. The camp features around the fire renew their benefits every minute you stay.','','','','','','','','','','','','','','','',16712188,'Resting by the campfire.','','','','','','','','','','','','','','','',16712190,0,0,0,0,0,0,0,0,0,0,0,0,1.0,1.0,1.0,0,0,0,0,0,0,1,0,0,0,0.0,0.0,0.0,0,0);
