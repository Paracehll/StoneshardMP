if (instance_exists(o_banditQuestBlackTablet))
    exit;

if (scr_quest_get_progress("BlackTablet", "BlackTablet_CheckGrimms") == 0)
{
    var _any = false;
    
    with (o_enemy)
    {
        if (target == other.id)
        {
            _any = true;
            break;
        }
    }
    
    if (!_any)
        scr_npc_transition_to_neutral();
}

if (scr_npc_lines_black_tablet_is_ritual_stage() && !scr_npc_lines_black_tablet_is_ritual_failed() && scr_npc_lines_black_tablet_is_enemy_present())
{
    scr_random_speech("npc_notalk", 100, id, true);
    exit;
}

if (scr_quest_get_progress("BlackTablet", "BlackTablet_CompleteRitual") == 0)
{
    with (o_npc_priest_RC)
    {
        scr_dialogue_start();
        scr_setside(5376);
        exit;
    }
}

if (sprite_index == s_RC_Undertaker_jailed && scr_quest_get_progress("BlackTablet", "BlackTablet_Free") != 0)
{
    var _is_idle = idle_state;
    avatar = 11905;
    idle_state = false;
    event_inherited();
    idle_state = _is_idle;
}
else
{
    avatar = 14321;
    event_inherited();
}

if (is_dialog && scr_dialogue_complete("__blacktablet_priestattacked_flag"))
{
    with (o_dialogue)
    {
        if (scr_dialogue_get_root_name() == "crossroad_chapel_grimms_intro")
        {
            scr_close_dialog();
            scr_cutscene_start();
            scr_camera_set_target(other.id);
        }
    }
}
