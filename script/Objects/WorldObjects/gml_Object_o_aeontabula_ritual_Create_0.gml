event_inherited();
image_speed = 1;

if (scr_quest_get_progress("BlackTablet", "BlackTablet_CompleteRitual") >= 0)
{
    sprite_index = s_ritual_aeontabula_end;
    image_index = image_number - 1;
}
else
{
    scr_set_lt();
}

if (scr_npc_lines_black_tablet_is_ritual_failed() || scr_npc_lines_black_tablet_is_ritual_complete())
{
    if (!scr_quest_get_progress("BlackTablet", "BlackTablet_PickTablet"))
    {
        scr_quest_set_progress("BlackTablet", "BlackTablet_PickTablet", 0);
        event_user(0);
    }
    else
    {
        instance_destroy();
    }
}
