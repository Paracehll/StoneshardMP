is_activate = false;
wave_start_delay_turns = 0;
wave_start_delay_active = false;
cleanup_preset_instances = [];
last_active_turn = scr_timeGetTimestamp();
time_frozen_until = -1;
max_waves = 3;

if (!scr_npc_lines_black_tablet_is_ritual_stage())
{
    with (all)
    {
        if (layer == other.layer)
            array_push(other.cleanup_preset_instances, id);
    }
}
else if (!scr_globaltile_get("blacktablet_ritual_structure_cleanup"))
{
    alarm[1] = 10;
}

if (scr_quest_get_progress("BlackTablet", "BlackTablet_CompleteRitual") >= 0)
{
    instance_destroy();
    exit;
}

if (!scr_npc_lines_black_tablet_is_ritual_stage())
{
    print_i("The ritual is inactive");
}
else if (scr_quest_get_progress("BlackTablet", "BlackTablet_FirstWave") >= 0)
{
    print_i("Ritual continued");
    is_activate = true;
    alarm[0] = 1;
}
else
{
    print_i("The ritual awaits");
}
