event_inherited();
dialog_id = "leif_quarrel";

if (!scr_quest_get_active("GatheringFollowersQuartermaster"))
{
    instance_destroy();
    exit;
}
