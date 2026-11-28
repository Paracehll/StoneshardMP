if (guiInteractiveState == 0 && is_activate)
    event_user(1);

if (guiInteractiveState == 4)
{
    var _availible = scr_rest_enemies_check() && scr_rest_debuffs_check();
    
    with (o_player)
    {
        if (isGround == -1)
            _availible = false;
    }
    
    if (_availible)
    {
        with (o_player)
        {
            context_target_id = -4;
            
            if (path || is_moving)
            {
                scr_stop_player();
                exit;
            }
        }
        
        event_inherited();
    }
    else
    {
        audio_play_sound(snd_mouse_skill_denied, 4, 0);
    }
}
else
{
    event_inherited();
}
