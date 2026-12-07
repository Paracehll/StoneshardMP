if (!scr_npc_lines_brynn_hunt_is_quest_available() || scr_dialogue_complete("__brynnBoarHunt_flag_failed"))
{
    instance_destroy_enemy_not_execute();
    exit;
}

var _is_quest_outcome = false;

if (scr_quest_get_complete("BrynnBoarHunt"))
{
    var _completion_timestamp = scr_quest_get_completed_at("BrynnBoarHunt");
    var _visit_timestamp = scr_npc_get_global_info("since_players_last_visit");
    
    if (scr_timeGetPassed(_completion_timestamp, 2) >= 24 && scr_timeGetPassed(_visit_timestamp, 2) > 2)
    {
        _is_quest_outcome = true;
        dialog_id = "brynn_hunt_bonus";
        interract_distance = 2;
        time_period_night = do_sleep;
    }
    else if (room != r_Toolshop_2floor)
    {
        dialog_id = "brynn_hunt_outro";
        scr_npc_set_global_info("since_players_last_visit", scr_timeGetTimestamp());
        var _target = 387807;
        target_array = [_target, _target, _target, _target];
    }
    else
    {
        instance_destroy_enemy_not_execute();
        exit;
    }
}
else if (!(scr_quest_get_started("BrynnBoarHunt") || scr_dialogue_complete("brynnHuntIntroAccept00")))
{
    var _target = 154200;
    target_array = [_target, _target, _target, _target];
    dialog_id = "brynn_hunt_intro";
    chat = false;
}
else if (room == r_Toolshop_cellar)
{
    ai_is_on = false;
    dialog_id = "brynn_hunt_enter";
    scr_invis_enable_npc(false);
}
else if (room == r_Brynn_SE && scr_dialogue_complete("brynnHuntIntroAccept00"))
{
    scr_npc_lines_brynn_hunt_cutscene_walk_to_cellar();
    var _target = array_try_get(target_array, 0) ?? -4;
    dialog_id = "brynn_hunt_intro";
    
    if (instance_exists(_target))
    {
        if (scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_KillGhoul") >= 0)
        {
            dialog_id = "brynn_hunt_outro";
            _target.npc_sprite = 468;
        }
        
        scr_npc_change_animation(_target.npc_sprite);
        var _x = _target.x + 13;
        var _y = _target.y + 13;
        scr_change_coordinat(_x, _y, id, true);
        scr_setside(_target, true);
    }
}
else if (scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_KillGhoul"))
{
    myfloor = "H1";
    dialog_id = "brynn_hunt_outro";
    scr_npc_set_global_info("current_floor", myfloor);
    var _target = 387807;
    
    if (instance_exists(_target))
        scr_change_coordinat(_target.x + 13, _target.y + 13);
}

if (!_is_quest_outcome)
{
    with (scr_effect_create(602, 100, id, id))
    {
        have_duration = false;
        draw_duration = false;
        
        if (buff_snd != -4)
            audio_stop_sound(buff_snd);
    }
    
    can_trade_array = [0, 0, 0, 0];
}
else if (scr_instance_exists_in_list(602))
{
    with (o_Bakery_1floorbg)
    {
        if (image_index == 1)
            image_index = 2;
    }
    
    with (o_db_hangover)
    {
        if (target == other.id && !have_duration)
            instance_destroy();
    }
}

event_inherited();
