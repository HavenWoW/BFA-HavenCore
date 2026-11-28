####################
#                  #
#     Westfall     #
#                  #
####################

-- https://github.com/HavenWoW/BFA-HavenCore/issues/738
DELETE FROM quest_poi WHERE QuestID=26355;
INSERT INTO quest_poi (QuestID, BlobIndex, Idx1, ObjectiveIndex, QuestObjectiveID, QuestObjectID, MapID, UiMapID, Priority, Flags, WorldEffectID, PlayerConditionID, SpawnTrackingID, AlwaysAllowMergingBlobs, VerifiedBuild) VALUES
(26355, 0, 0, -1, 0, 0, 0, 52, 0, 0, 0, 0, 0, 0, 35662);

DELETE FROM quest_poi_points WHERE QuestID=26355;
INSERT INTO quest_poi_points (QuestID, Idx1, Idx2, X, Y, VerifiedBuild) VALUES
(26355, 0, 0, -9797, 1595, 35662);

-- https://github.com/HavenWoW/BFA-HavenCore/issues/690
-- Remove quest requirement for loot
UPDATE creature_loot_template SET QuestRequired=0 WHERE Item=1357;

-- https://github.com/HavenWoW/BFA-HavenCore/issues/685
DELETE FROM quest_offer_reward WHERE ID IN(26322,26370);
INSERT INTO quest_offer_reward (ID, Emote1, Emote2, Emote3, Emote4, EmoteDelay1, EmoteDelay2, EmoteDelay3, EmoteDelay4, RewardText, VerifiedBuild) VALUES
(26322, 0, 0, 0, 0, 0, 0, 0, 0, 'I will deploy a battalion of soldiers to Westfall at once! With the Defias Brotherhood reborn, an old threat to the kingdom is renewed.', 35662),
(26370, 0, 0, 0, 0, 0, 0, 0, 0, 'Five years of work burned to the ground in five minutes. Damn the Defias!$B$BAnd this is only the beginning, $n! We have a long, hard road ahead of us.', 35662);


-- https://github.com/HavenWoW/BFA-HavenCore/issues/476
-- Remove PVP Flag
UPDATE creature_template SET unit_flags=0 WHERE entry=830;
UPDATE creature_template SET unit_flags=0 WHERE entry=831;
UPDATE creature_template SET unit_flags=0 WHERE entry=1216;

-- Set wider movement
UPDATE creature SET MovementType=1,spawndist=7 WHERE id IN(830,831,1216);


-- Delete beach NPCs double entry
DELETE FROM creature WHERE guid IN(
215865,216150,216151,214826,214825,214828,216019,214815,216149,214974,
214704,214706,215175,215166,216324,215179,215174,216326,215159,216327,
216340,216335,216337,215452,215453,215842,215173,216334,215181,216346,
215185,215110,216350,216345,215183,216348,216248,214963);
