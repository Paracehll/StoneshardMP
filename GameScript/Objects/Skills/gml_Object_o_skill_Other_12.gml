success = false;

with (o_abilities)
{
    if (is_activate)
        scr_guiInteractiveEventPerform(id, 23);
}

if (!instance_exists(o_player))
    exit;

if (o_player.is_moving)
    alarm[10] = 5;

if (o_player.path)
    scr_stop_player();

if (class == "spell")
{
    if (!ds_list_empty(o_player.lock_spells))
    {
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
        exit;
    }
}

if ((ds_list_empty(o_player.lock_skills) && !o_player.lock_movement) || skill_is_invisible)
{
    with (o_skill)
        is_activate = false;
    
    if (lock_movement)
    {
        with (o_player)
            lock_movement = false;
    }
    
    if (cd_delay || (scr_get_value_Dmap(skill, "KD") == 0 && math_round(o_player.MP) >= MPcost && image_index == 0))
    {
        diss = 400;
        
        if (pointed != "No Target")
            audio_play_sound(click_snd, 3, 0);
        
        event_user(0);
        success = true;
    }
    else
    {
        audio_play_sound(snd_mouse_skill_denied, 3, 0);
    }
}
else
{
    audio_play_sound(snd_mouse_skill_denied, 3, 0);
}
