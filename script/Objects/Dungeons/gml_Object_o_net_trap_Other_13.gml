event_inherited();

if (!is_disarm)
{
    with (target)
    {
        scr_noise_source_produce(6);
        scr_guiAnimation_ext(x, y, 1031);
    }
}

with (target)
{
    if (scr_chance_value(100 - EVS))
    {
        with (scr_create_debuff_net(id, id))
            netDropOnDestroy = false;
    }
}

if (room == r_AldaCabin && scr_quest_get_active("GatheringFollowersHuntress") && !scr_dialogue_complete("hutAlda01"))
{
    var _type = is_disarm ? "trap_disarmed" : "trap_triggered";
    is_dialog = true;
    scr_npc_lines_verren_caravan_hiring_alda_start_dialogue(_type);
}
