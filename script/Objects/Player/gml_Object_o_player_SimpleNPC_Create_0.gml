depth = -y - 20;

if (global.is_load_game || scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_FindOdar") >= 0)
{
    instance_create_depth(454, 454, 0, o_abstract_player);
    instance_destroy();
}

state = "";
faction = "";
