if (instance_exists(owner))
{
    var _is_visible = is_visible(owner);
    
    if (_is_visible || is_player(owner))
    {
        if (alarm0_delay == -1)
        {
            if (sprite_exists(animation_sprite))
                alarm0_delay = max(1, (sprite_get_number(animation_sprite) - 1) / sprite_get_speed(animation_sprite));
            else
                alarm0_delay = 1;
        }
        
        with (o_player)
            turn_available = false;
    }
    else
    {
        alarm0_delay = _is_visible ? 1 : 0;
        is_fast_animation = true;
    }
}

if (alarm0_delay < 1)
{
    alarm[0] = -1;
    event_perform(ev_alarm, 0);
}
else
{
    alarm[0] = alarm0_delay;
}
