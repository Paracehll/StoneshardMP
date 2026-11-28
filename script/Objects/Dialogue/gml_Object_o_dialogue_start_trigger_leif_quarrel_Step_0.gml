var _quest = "GatheringFollowersQuartermaster";

if (scr_dialogue_complete("leifQuarrelSverk00") || scr_quest_get_progress(_quest, "GatheringFollowersQuartermaster_WinTheFight") >= 0)
{
    instance_destroy();
    exit;
}

event_inherited();
