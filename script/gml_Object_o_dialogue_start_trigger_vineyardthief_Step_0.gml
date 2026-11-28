if (scr_dialogue_complete("vineryThiefConfront00") || scr_quest_get_progress("VineryThief", "VineryThief_FindThief"))
{
    instance_destroy();
    exit;
}

with (o_npc_vineyard_thief)
{
    if (is_player_enemy)
    {
        instance_destroy(other.id);
        exit;
    }
    
    if (!instance_is(target, 1625))
        exit;
}

event_inherited();
