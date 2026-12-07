-- ============================================================================
-- Fix: Neutralize misnumbered SmartAI action_type = 211 rows in bfa_world
--
-- Why this is needed:
--   1. Imported SQL scripts (such as Kayn/Altruis actionlist 9726508, NPC
--      600024, and Lord Maxwell Tyrosus 9025901) were written for another core
--      fork where action_type 211 was "Remove Quest Rewarded", passing a
--      Quest ID (e.g., 40374) in action_param1.
--   2. In BFA-HavenCore (SmartScriptMgr.h:633), action_type 211 is actually
--      SMART_ACTION_SET_POWER_TYPE, which expects a Powers enum (0..18).
--   3. Passing a Quest ID into SetPowerType triggers an immediate fatal
--      assertion failure in DB2Stores.cpp:2734 ("power < MAX_POWERS").
--   4. Verified that zero valid SET_POWER_TYPE rows (action_param1 0..18)
--      exist in smart_scripts, and BFA-HavenCore has no remove-quest action.
--
-- What this script does:
--   - Changes action_type from 211 to 0 (SMART_ACTION_NONE = harmless no-op)
--     so script chains and timers continue running without crashing.
--   - Prefixes the comment column with "[FIXED-211] " and leaves
--     action_param1 intact so original Quest IDs remain easy to find later.
-- ============================================================================


--   NPC : https://www.wowhead.com/npc=99254/altruis-the-sufferer
--   Quest tested on : https://www.wowhead.com/quest=40816/the-power-to-survive

USE bfa_world;

UPDATE smart_scripts
SET action_type = 0,
    comment = CONCAT('[FIXED-211] ', COALESCE(comment, ''))
WHERE action_type = 211;

