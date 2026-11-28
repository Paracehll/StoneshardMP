if (instance_exists(o_player))
{
    var _x = scr_round_cell(mouse_x);
    var _y = scr_round_cell(mouse_y);
    
    if (scr_quest_check_bedroll_placement_blockers() || global.floor_counter > 0)
    {
        scr_random_speech("player_bedForbidden", 100, 5376);
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
    }
    else if (!scr_pat_prototype(_x, _y, 0, 0) && scr_is_ground(x, y))
    {
        scr_skill_call_buff(2871, 5376);
        instance_create_depth(scr_round_cell(mouse_x) + 13, scr_round_cell(mouse_y) + 13, 0, o_campbed_crafted);
        scr_actionsLog("setBedroll", [scr_actionsLogGetName(5376)]);
        
        with (parent)
            instance_destroy();
        
        scr_allturn();
        
        with (o_floor_target)
            event_user(2);
    }
    else
    {
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
    }
}

event_user(15);
