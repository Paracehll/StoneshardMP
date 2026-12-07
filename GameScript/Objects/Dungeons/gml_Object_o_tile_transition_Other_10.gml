if (scr_quest_get_active("CaravanUpgrades") && scr_caravanPositionGetDistance() == 0)
{
    if (!scr_quest_get_progress("CaravanUpgrades", "CaravanUpgrades_Upgrade") && scr_instance_exists_item(9655))
    {
        with (o_player)
            scr_random_speech("cantExit", 100, id, true);
        
        audio_play_sound(snd_mouse_skill_denied, 0, false);
        exit;
    }
}

if (instance_exists(o_BlackTablet_ritual_controller))
    scr_npc_lines_black_tablet_ritual_check_leave_location();

var _snd = audio_play_sound(snd_out_grass_surface_footstep_transition, 1, 0);
audio_sound_pitch(_snd, random_range(0.95, 1.05));
event_inherited();
